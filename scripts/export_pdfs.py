#!/usr/bin/env python3
"""Batch-generate Account-wise (and Sector/Service-Line fallback) PDFs from local Box Drive ZIP/JSON submissions.

Uses Python standard library + headless Microsoft Edge/Chrome (--print-to-pdf),
so no external pip packages are required.
"""

from __future__ import annotations

import argparse
import base64
import hashlib
import html
import io
import json
import re
import subprocess
import sys
import tempfile
import zipfile
from datetime import datetime
from pathlib import Path

DEFAULT_SUBMISSIONS_DIR = Path(r"C:\Users\RishikeshDarwade\Box\FNC India Yearbook 2026\SUBMISSIONS")
BOX_FOLDER_URL = "https://ibm.box.com/s/o7k3n817lqkk597rtwswgb3ixi3i9s8x"

BROWSER_CANDIDATES = [
    r"C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe",
    r"C:\Program Files\Microsoft\Edge\Application\msedge.exe",
    r"C:\Program Files\Google\Chrome\Application\chrome.exe",
    r"C:\Program Files (x86)\Google\Chrome\Application\chrome.exe",
]

IMAGE_MIME = {
    ".png": "image/png",
    ".jpg": "image/jpeg",
    ".jpeg": "image/jpeg",
    ".webp": "image/webp",
    ".gif": "image/gif",
    ".svg": "image/svg+xml",
}

NA_RE = re.compile(r"^(n/?a|na|none|null|-|—)$", re.IGNORECASE)


def esc(val: object) -> str:
    return html.escape("" if val is None else str(val), quote=True)


def is_na(val: object) -> bool:
    s = ("" if val is None else str(val)).strip()
    return not s or bool(NA_RE.match(s))


def safe_filename(name: str) -> str:
    cleaned = re.sub(r'[<>:"/\\|?*]+', "_", name.strip())
    cleaned = re.sub(r"\s+", "_", cleaned).strip("._")
    return cleaned[:90] or "Unnamed"


def find_browsers(custom_path: str | None = None) -> list[str]:
    found = []
    if custom_path and Path(custom_path).is_file():
        found.append(custom_path)
    for p in BROWSER_CANDIDATES:
        if Path(p).is_file() and p not in found:
            found.append(p)
    if not found:
        raise FileNotFoundError(
            "Could not find Microsoft Edge or Google Chrome. Pass --browser <path_to_exe>."
        )
    return found


def parse_ts(iso_str: str | None) -> float:
    if not iso_str:
        return 0.0
    try:
        return datetime.fromisoformat(iso_str.replace("Z", "+00:00")).timestamp()
    except ValueError:
        return 0.0


def upsert_story(store: dict[str, dict], data: dict, images: list[dict]) -> bool:
    if not isinstance(data, dict) or "details" not in data or "story" not in data:
        return False
    key = (
        data.get("draftId")
        or data.get("id")
        or data.get("tag")
        or f"{data.get('details', {}).get('submittedBy', 'story')}_{data.get('submittedAt', '')}"
    )
    prev = store.get(key)
    next_ts = parse_ts(data.get("submittedAt"))
    prev_ts = parse_ts(prev["data"].get("submittedAt")) if prev else -1.0
    if not prev or next_ts >= prev_ts:
        store[key] = {"key": key, "data": data, "images": images}
        return True
    return False


def read_zip_bytes(raw_bytes: bytes, store: dict[str, dict]) -> tuple[int, int]:
    added = 0
    nested = 0
    try:
        zf = zipfile.ZipFile(io.BytesIO(raw_bytes))
    except zipfile.BadZipFile:
        return 0, 0

    with zf:
        names = [n for n in zf.namelist() if not n.endswith("/") and not n.startswith("__MACOSX")]
        jsons = [n for n in names if n.lower().endswith(".json")]
        inner_zips = [n for n in names if n.lower().endswith(".zip")]

        if jsons:
            images = []
            for n in names:
                ext = Path(n).suffix.lower()
                mime = IMAGE_MIME.get(ext)
                if not mime:
                    continue
                try:
                    img_bytes = zf.read(n)
                    parts = n.split("/")
                    folder = parts[-2] if len(parts) > 1 else "Assets"
                    images.append(
                        {
                            "name": Path(n).name,
                            "folder": folder,
                            "ext": ext,
                            "bytes": img_bytes,
                        }
                    )
                except Exception:
                    pass

            for jname in jsons:
                try:
                    data = json.loads(zf.read(jname).decode("utf-8"))
                    if upsert_story(store, data, images if len(jsons) == 1 else []):
                        added += 1
                except Exception:
                    pass

        for iz in inner_zips:
            nested += 1
            try:
                sub_added, sub_nested = read_zip_bytes(zf.read(iz), store)
                added += sub_added
                nested += sub_nested
            except Exception:
                pass

    return added, nested


def collect_stories(input_dir: Path) -> list[dict]:
    store: dict[str, dict] = {}
    zip_files = sorted(
        p for p in input_dir.rglob("*.zip")
        if "02_heavy_media" not in {part.lower() for part in p.parts}
    )
    json_files = sorted(
        p for p in input_dir.rglob("*.json")
        if "02_heavy_media" not in {part.lower() for part in p.parts}
    )

    total_zips = len(zip_files)
    print(f"Found {total_zips} ZIP file(s) and {len(json_files)} JSON file(s) (skipping 02_Heavy_Media).")
    for idx, zp in enumerate(zip_files, 1):
        print(f"  [{idx}/{total_zips}] Reading {zp.name} ...", flush=True)
        try:
            read_zip_bytes(zp.read_bytes(), store)
        except Exception as exc:
            print(f"[warn] Skipping {zp}: {exc}", file=sys.stderr)

    for jp in json_files:
        if jp.name.lower() == "summary.json":
            continue
        try:
            data = json.loads(jp.read_text(encoding="utf-8"))
            upsert_story(store, data, [])
        except Exception:
            pass

    return list(store.values())


def group_stories(stories: list[dict]) -> list[dict]:
    groups: dict[str, dict] = {}
    for item in stories:
        d = item["data"]
        details = d.get("details") or {}
        story = d.get("story") or {}
        raw_acc = (story.get("clientName") or "").strip()
        raw_sec = (details.get("sector") or "").strip()
        raw_sl = (details.get("serviceLine") or "").strip()

        if not is_na(raw_acc):
            kind, label = "Account", raw_acc
        elif not is_na(raw_sec):
            kind, label = "Sector", raw_sec
        elif not is_na(raw_sl):
            kind, label = "Service Line", raw_sl
        else:
            kind, label = "Unassigned", "Unspecified"

        key = f"{kind}::{label.lower()}"
        if key not in groups:
            groups[key] = {"key": key, "kind": kind, "label": label, "stories": []}
        groups[key]["stories"].append(item)

    order = {"Account": 0, "Sector": 1, "Service Line": 2, "Unassigned": 3}
    result = sorted(groups.values(), key=lambda g: (order[g["kind"]], g["label"].lower()))
    for g in result:
        g["stories"].sort(key=lambda it: ((it["data"].get("story") or {}).get("title") or "").lower())
    return result


def build_html(groups: list[dict], doc_title: str, img_dir: Path, include_images: bool = True) -> str:
    total_stories = sum(len(g["stories"]) for g in groups)
    toc_rows = []
    group_sections = []

    for g in groups:
        kind = g["kind"]
        label = g["label"]
        badge_cls = "badge--acc" if kind == "Account" else "badge--sec"
        cards = []

        for item in g["stories"]:
            d = item["data"]
            details = d.get("details") or {}
            story = d.get("story") or {}
            impact = d.get("impact") or {}
            assets = d.get("assets") or {}
            people = d.get("people") or {}
            approval = d.get("approval") or {}

            tag_val = d.get("tag") or d.get("draftId") or "N/A"
            heavy_tag = assets.get("heavyMediaTag") or tag_val

            toc_rows.append(
                f"<tr>"
                f"<td><span class='badge {badge_cls}'>{esc(kind)}</span> <strong>{esc(label)}</strong></td>"
                f"<td>{esc(story.get('title') or 'Untitled')}</td>"
                f"<td class='mono'>{esc(tag_val)}</td>"
                f"<td>{esc(details.get('sector') or '—')}</td>"
                f"<td>{esc(details.get('serviceLine') or '—')}</td>"
                f"<td>{esc(approval.get('reviewed') or '—')}</td>"
                f"</tr>"
            )

            thumbs_html = ""
            if include_images and item["images"]:
                fig_parts = []
                for img in item["images"][:6]:
                    digest = hashlib.sha1(img["bytes"]).hexdigest()[:16]
                    img_file = img_dir / f"img_{digest}{img['ext']}"
                    if not img_file.exists():
                        img_file.write_bytes(img["bytes"])
                    fig_parts.append(
                        f"<figure><img src='{img_file.resolve().as_uri()}' alt='{esc(img['name'])}'>"
                        f"<figcaption>{esc(img['folder'])}: {esc(img['name'])}</figcaption></figure>"
                    )
                thumbs_html = (
                    f"<div class='media-sec'>"
                    f"<div class='media-sec__title'>Visual Assets ({min(len(item['images']), 6)})</div>"
                    f"<div class='media-grid'>{''.join(fig_parts)}</div>"
                    f"</div>"
                )

            heavy_html = ""
            if assets.get("hasHeavyMedia"):
                heavy_html = (
                    f"<div class='heavy-box'>"
                    f"<strong>Heavy Media (&gt;200 MB / Extra Files)</strong> · Story Tag: <code class='mono'>{esc(heavy_tag)}</code><br>"
                    f"Box Folder: <a href='{BOX_FOLDER_URL}'>{BOX_FOLDER_URL}</a><br>"
                    f"<span>Open <strong>02_Heavy_Media</strong> in Box and search for <strong>Description</strong> = "
                    f"<code class='mono'>{esc(heavy_tag)}</code> or <strong>File Name</strong> starting with "
                    f"<code class='mono'>{esc(heavy_tag)}</code>.</span>"
                    f"</div>"
                )

            visual_names = ", ".join(v.get("name", "") for v in (assets.get("visuals") or []) if v.get("name")) or "None"
            logo_names = ", ".join(v.get("name", "") for v in (assets.get("logo") or []) if v.get("name")) or "None"
            people_list = ", ".join(impact.get("people") or []) or "—"
            theme_str = esc(story.get("theme") or "—") + (f" · {esc(story.get('subTheme'))}" if story.get("subTheme") else "")
            submitted_at = (d.get("submittedAt") or "")[:19].replace("T", " ") or "—"
            full_content_row = (
                f"<dt>Full content</dt><dd>{esc(story.get('fullContent')) if story.get('fullContent') else '—'}</dd>"
            )
            if people.get("featured") == "yes":
                role = f", {esc(people.get('role'))}" if people.get("role") else ""
                quote = f"\n“{esc(people.get('quote'))}”" if people.get("quote") else ""
                photo_names = ", ".join(v.get("name", "") for v in (people.get("photo") or []) if v.get("name"))
                photo_line = f"\nPhoto: {esc(photo_names)}" if photo_names else ""
                featured_row = f"<dt>Featured leader</dt><dd>Yes — <strong>{esc(people.get('name') or '')}</strong>{role}{quote}{photo_line}</dd>"
            else:
                featured_row = f"<dt>Featured leader</dt><dd>{esc(people.get('featured') or 'No')}</dd>"

            summary_html = (
                f"<p class='lead'>{esc(story.get('summary'))}</p>"
                if story.get("summary")
                else ""
            )
            def sec_card(num: str, title: str, rows_html: str) -> str:
                return (
                    f"<div class='rv-sec'>"
                    f"<div class='rv-sec__head'><span class='rv-sec__num'>{num}</span><h4>{title}</h4></div>"
                    f"<dl class='kv'>{rows_html}</dl>"
                    f"</div>"
                )

            sec_details_story = sec_card(
                "01",
                "Submission &amp; story details",
                f"<dt>Sector</dt><dd>{esc(details.get('sector') or 'N/A')}</dd>"
                f"<dt>Service line</dt><dd>{esc(details.get('serviceLine') or 'N/A')}</dd>"
                f"<dt>Submitted by</dt><dd>{esc(details.get('submittedBy') or '—')} ({esc(details.get('email') or '—')})</dd>"
                f"<dt>Content owner</dt><dd>{esc(details.get('owner') or '—')}</dd>"
                f"<dt>Theme / Focus area</dt><dd>{theme_str}</dd>"
                f"<dt>Market</dt><dd>{esc(story.get('market') or '—')}</dd>"
                f"<dt>Account / Client</dt><dd><strong>{esc(story.get('clientName') or 'N/A')}</strong></dd>"
                f"<dt>Content type</dt><dd>{esc(story.get('contentType') or '—')}</dd>"
                f"<dt>Key highlights</dt><dd>{esc(story.get('highlights') or '—')}</dd>"
                f"{full_content_row}",
            )
            sec_impact = sec_card(
                "02",
                "Context &amp; impact",
                f"<dt>Client context</dt><dd>{esc(impact.get('clientContext') or '—')}</dd>"
                f"<dt>FNC India contribution</dt><dd>{esc(impact.get('contribution') or '—')}</dd>"
                f"<dt>Business impact</dt><dd>{esc(impact.get('impact') or '—')}</dd>"
                f"<dt>People / teams involved</dt><dd>{esc(people_list)}</dd>",
            )
            sec_assets = sec_card(
                "03",
                "Visual assets",
                f"<dt>Supporting visuals</dt><dd>{esc(visual_names)}{heavy_html}</dd>"
                f"<dt>Client logo</dt><dd>{esc(logo_names)}</dd>",
            )
            sec_people = sec_card("04", "People &amp; quotes", featured_row)
            sec_approval = sec_card(
                "05",
                "Review &amp; approval",
                f"<dt>Lead review status</dt><dd>{esc(approval.get('reviewed') or '—')}</dd>"
                f"<dt>Approver</dt><dd>{esc(approval.get('approver') or 'N/A')}</dd>"
                f"<dt>Publication clearance</dt><dd>{esc(approval.get('cleared') or '—')}</dd>",
            )

            cards.append(
                f"<article class='story story--break'>"
                f"<div class='story__head'>"
                f"<div class='story__topbar'></div>"
                f"<div class='story__meta'>"
                f"<span><span class='badge {badge_cls}'>{esc(kind)}</span> <strong>{esc(label)}</strong></span>"
                f"<span class='tag-pill mono'>Story Tag: {esc(tag_val)}</span>"
                f"<span class='mono' style='color:#525252;margin-left:auto'>Submitted: {esc(submitted_at)}</span>"
                f"</div>"
                f"<h3>{esc(story.get('title') or 'Untitled story')}</h3>"
                f"{summary_html}"
                f"</div>"
                f"<div class='rv-grid'>{sec_details_story}{sec_impact}{sec_assets}{sec_people}{sec_approval}</div>"
                f"{thumbs_html}"
                f"</article>"
            )

        suffix = " (Account N/A)" if kind != "Account" else ""
        group_sections.append(
            f"<section class='group'>"
            f"<div class='group__banner'>"
            f"<span class='badge {badge_cls}'>{esc(kind)}{suffix}</span>"
            f"<h2><strong>{esc(label)}</strong></h2>"
            f"<span class='group__count'>{len(g['stories'])} {'story' if len(g['stories']) == 1 else 'stories'}</span>"
            f"</div>"
            f"{''.join(cards)}"
            f"</section>"
        )

    now_str = datetime.now().strftime("%d %b %Y, %I:%M %p")
    return f"""<!doctype html><html lang="en"><head><meta charset="utf-8"><title>{esc(doc_title)}</title>
<style>
  @page {{ size: A4; margin: 13mm 13mm 15mm; }}
  * {{ box-sizing: border-box; -webkit-print-color-adjust: exact; print-color-adjust: exact; }}
  body {{ font-family: 'IBM Plex Sans', 'Segoe UI', Arial, sans-serif; color: #161616; background: #fff; margin: 0; padding: 0; line-height: 1.5; font-size: 9.75pt; }}
  .mono {{ font-family: 'IBM Plex Mono', Consolas, monospace; font-size: 8.25pt; }}
  a {{ color: #0f62fe; word-break: break-all; }}
  .cover {{ border-top: 4px solid #0f62fe; background: #f4f4f4; padding: 1rem 1.15rem; margin-bottom: 1rem; }}
  .cover__eye {{ font-size: 8pt; text-transform: uppercase; letter-spacing: .6px; color: #0f62fe; font-weight: 700; }}
  .cover h1 {{ margin: .25rem 0 .35rem; font-size: 19pt; font-weight: 300; color: #161616; }}
  .cover__sub {{ color: #525252; font-size: 9pt; margin: 0; }}
  .cover__box {{ margin-top: .75rem; padding: .6rem .8rem; background: #fff; border: 1px solid #d0e2ff; border-left: 3px solid #0f62fe; font-size: 8.5pt; line-height: 1.45; }}
  .toc-wrap {{ page-break-after: always; break-after: page; }}
  .toc {{ width: 100%; border-collapse: collapse; margin-bottom: 1rem; font-size: 8.25pt; }}
  .toc th, .toc td {{ border: 1px solid #e0e0e0; padding: .42rem .55rem; text-align: left; vertical-align: top; }}
  .toc th {{ background: #161616; color: #fff; font-weight: 600; }}
  .toc tr:nth-child(even) td {{ background: #fafafa; }}
  .badge {{ display: inline-block; padding: 2px 7px; font-size: 7.25pt; font-weight: 700; border-radius: 2px; text-transform: uppercase; letter-spacing: .3px; }}
  .badge--acc {{ background: #d0e2ff; color: #0043ce; }}
  .badge--sec {{ background: #e8daff; color: #491d8b; }}
  .group {{ margin-top: 0; }}
  .group__banner {{ display: flex; align-items: center; gap: .6rem; padding: .55rem .85rem; background: #161616; color: #fff; border-left: 4px solid #0f62fe; margin-bottom: .85rem; page-break-after: avoid; break-after: avoid; }}
  .group__banner h2 {{ margin: 0; font-size: 12.5pt; font-weight: 600; flex: 1; color: #fff; }}
  .group__count {{ font-size: 8.25pt; color: #c6c6c6; font-weight: 500; }}
  .story {{ padding: 0 0 .5rem; }}
  .story--break {{ page-break-after: always; break-after: page; }}
  .group:last-child .story--break:last-child {{ page-break-after: auto; break-after: auto; }}
  .story__head {{ background: #f4f4f4; border: 1px solid #e0e0e0; border-top: 0; padding: 0 1rem .85rem; margin-bottom: .85rem; page-break-inside: avoid; break-inside: avoid; }}
  .story__topbar {{ height: 4px; margin: 0 -1rem .75rem; background: linear-gradient(90deg, #0f62fe, #8a3ffc); }}
  .story__meta {{ font-size: 8.25pt; color: #393939; margin-bottom: .45rem; display: flex; flex-wrap: wrap; align-items: center; gap: .45rem; }}
  .tag-pill {{ display: inline-block; background: #edf5ff; border: 1px solid #a6c8ff; color: #002d9c; padding: 2px 8px; border-radius: 2px; font-weight: 600; }}
  .story h3 {{ margin: .15rem 0 .4rem; font-size: 14.5pt; font-weight: 600; color: #161616; line-height: 1.28; }}
  .lead {{ font-size: 10pt; color: #393939; margin: 0; line-height: 1.48; }}
  .rv-grid {{ display: block; }}
  .rv-sec {{ border: 1px solid #e0e0e0; background: #fff; margin-bottom: .7rem; }}
  .rv-sec__head {{ display: flex; align-items: center; gap: .5rem; padding: .42rem .75rem; background: #f4f4f4; border-bottom: 1px solid #e0e0e0; page-break-after: avoid; break-after: avoid; }}
  .rv-sec__num {{ font-family: 'IBM Plex Mono', Consolas, monospace; font-size: 7.5pt; font-weight: 700; color: #0f62fe; background: #edf5ff; padding: 1px 5px; border-radius: 2px; }}
  .rv-sec__head h4 {{ margin: 0; font-size: 9pt; font-weight: 600; text-transform: uppercase; letter-spacing: .4px; color: #161616; }}
  .kv {{ display: grid; grid-template-columns: 11.5rem 1fr; gap: 0 1rem; margin: 0; padding: 0 .75rem; font-size: 9pt; }}
  .kv dt {{ font-weight: 600; color: #525252; padding: .42rem 0; border-bottom: 1px solid #ececec; }}
  .kv dd {{ margin: 0; padding: .42rem 0; border-bottom: 1px solid #ececec; white-space: pre-wrap; overflow-wrap: anywhere; color: #161616; }}
  .kv dt:last-of-type, .kv dd:last-of-type {{ border-bottom: 0; }}
  .heavy-box {{ margin-top: .45rem; padding: .5rem .7rem; background: #fff8e1; border-left: 3px solid #f1c21b; font-size: 8.25pt; line-height: 1.45; white-space: normal; }}
  .media-sec {{ margin-top: .75rem; border: 1px solid #e0e0e0; padding: .65rem .75rem; background: #fafafa; page-break-inside: avoid; break-inside: avoid; }}
  .media-sec__title {{ font-size: 8.5pt; font-weight: 700; text-transform: uppercase; letter-spacing: .35px; color: #161616; margin-bottom: .5rem; }}
  .media-grid {{ display: grid; grid-template-columns: repeat(2, 1fr); gap: .6rem; }}
  .media-grid figure {{ margin: 0; border: 1px solid #d0d0d0; padding: .35rem; background: #fff; page-break-inside: avoid; break-inside: avoid; }}
  .media-grid img {{ width: 100%; height: auto; max-height: 230px; object-fit: contain; display: block; background: #fafafa; }}
  .media-grid figcaption {{ font-size: 7.25pt; color: #525252; margin-top: .3rem; word-break: break-all; }}
</style></head>
<body>
  <div class="toc-wrap">
    <div class="cover">
      <div class="cover__eye">FNC India Yearbook 2026 · Story Review Pack</div>
      <h1>{esc(doc_title)}</h1>
      <p class="cover__sub">Generated {esc(now_str)} · {total_stories} {'story' if total_stories == 1 else 'stories'} across {len(groups)} {'group' if len(groups) == 1 else 'groups'} (grouped Account-wise, then Sector-wise when Account is N/A)</p>
      <div class="cover__box">
        <strong>Check original ZIP bundles in IBM Box:</strong> <a href="{BOX_FOLDER_URL}">{BOX_FOLDER_URL}</a><br>
        Open your Sector / Service Line folder → <code class="mono">01_Story_Submissions</code> (or <code class="mono">02_Heavy_Media</code>) and search by the <strong>Story Tag</strong> listed below.
      </div>
    </div>
    <table class="toc">
      <thead><tr><th>Group</th><th>Story Title</th><th>Tag</th><th>Sector</th><th>Service Line</th><th>Review</th></tr></thead>
      <tbody>{''.join(toc_rows)}</tbody>
    </table>
  </div>
  {''.join(group_sections)}
</body></html>"""


def render_pdf(browsers: list[str], html_content: str, out_pdf: Path, tmp_dir: Path, idx: int) -> None:
    tmp_html = tmp_dir / f"{out_pdf.stem}.html"
    tmp_html.write_text(html_content, encoding="utf-8")
    out_pdf.parent.mkdir(parents=True, exist_ok=True)
    last_err = None
    for b_idx, browser_exe in enumerate(browsers):
        prof_dir = tmp_dir / f"prof_{idx}_{b_idx}"
        prof_dir.mkdir(exist_ok=True)
        cmd = [
            browser_exe,
            "--headless=new",
            "--disable-gpu",
            "--disable-extensions",
            "--no-first-run",
            "--disable-background-networking",
            "--no-pdf-header-footer",
            f"--user-data-dir={prof_dir.resolve()}",
            f"--print-to-pdf={out_pdf.resolve()}",
            tmp_html.resolve().as_uri(),
        ]
        try:
            res = subprocess.run(cmd, capture_output=True, text=True, timeout=60)
            if res.returncode == 0 and out_pdf.is_file():
                return
            last_err = RuntimeError(f"exit {res.returncode}: {res.stderr.strip()}")
        except subprocess.TimeoutExpired:
            last_err = RuntimeError(f"{Path(browser_exe).name} timed out after 60s")
    raise RuntimeError(f"PDF export failed for {out_pdf.name}: {last_err}")


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Generate Account-wise (and Sector/Service-Line fallback) PDFs from local Box Drive folders."
    )
    parser.add_argument(
        "input_dir",
        help="Path to mounted Box Drive folder containing YB26-*.zip / JSON submissions",
    )
    parser.add_argument(
        "-o", "--output", default=None,
        help="Output directory for generated PDFs (default: Box SUBMISSIONS\\<FolderName>)",
    )
    parser.add_argument(
        "--combined", action="store_true",
        help="Also generate All_Stories_Combined.pdf alongside per-group PDFs",
    )
    parser.add_argument(
        "--no-images", action="store_true",
        help="Skip embedding visual asset images in the PDFs",
    )
    parser.add_argument(
        "--browser", default=None,
        help="Optional path to msedge.exe or chrome.exe",
    )
    args = parser.parse_args()

    in_dir = Path(args.input_dir).expanduser().resolve()
    if not in_dir.is_dir():
        print(f"Error: Input directory not found: {in_dir}", file=sys.stderr)
        return 1

    browsers = find_browsers(args.browser)
    print(f"Scanning {in_dir} ...")
    stories = collect_stories(in_dir)
    if not stories:
        print("No valid YB26 story submissions found.")
        return 1

    groups = group_stories(stories)
    if args.output:
        out_dir = Path(args.output).expanduser().resolve()
    else:
        folder_name = in_dir.parent.name if in_dir.name.lower() == "01_story_submissions" else in_dir.name
        out_dir = (DEFAULT_SUBMISSIONS_DIR / folder_name).resolve()
    out_dir.mkdir(parents=True, exist_ok=True)
    print(f"Found {len(stories)} unique stories across {len(groups)} groups. Exporting PDFs to {out_dir} ...")

    with tempfile.TemporaryDirectory() as td:
        tmp_dir = Path(td)
        img_dir = tmp_dir / "imgs"
        img_dir.mkdir(exist_ok=True)

        for idx, g in enumerate(groups, 1):
            prefix = safe_filename(g["kind"])
            name = safe_filename(g["label"])
            pdf_path = out_dir / f"{prefix}_{name}.pdf"
            title = f"FNC India Yearbook 2026 — {g['kind']}: {g['label']}"
            print(f"[{idx}/{len(groups)}] Rendering {pdf_path.name} ({len(g['stories'])} stories) ...", flush=True)
            try:
                html_str = build_html([g], title, img_dir, include_images=not args.no_images)
                render_pdf(browsers, html_str, pdf_path, tmp_dir, idx)
            except Exception as exc:
                print(f"[warn] Failed {pdf_path.name}: {exc}", file=sys.stderr)

        if args.combined:
            comb_path = out_dir / "All_Stories_Combined.pdf"
            print(f"[combined] Rendering {comb_path.name} ({len(stories)} stories) ...", flush=True)
            try:
                html_str = build_html(
                    groups,
                    "FNC India Yearbook 2026 — All Accounts & Sectors",
                    img_dir,
                    include_images=not args.no_images,
                )
                render_pdf(browsers, html_str, comb_path, tmp_dir, 0)
            except Exception as exc:
                print(f"[warn] Failed {comb_path.name}: {exc}", file=sys.stderr)

    print("Done.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
