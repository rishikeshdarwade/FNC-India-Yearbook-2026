# FNC India Yearbook 2026 — Submission Portal

A zero-backend, zero-license static web application for collecting **FNC India Yearbook 2026** story submissions and visual assets as a single self-contained **`.zip` bundle** via **IBM Box File Request**.

## How It Works

1. **Portal ([index.html](index.html)):** Carbon Design System v11 SPA with the 6-step guided story form, live Yearbook Preview rail, `localStorage` draft auto-save, and `@carbon/pictograms`.
2. **Visual Assets (Step 4 & Step 5):** Contributors select their photos, videos, audio, and client logo in the portal for live thumbnail previews.
3. **Single-File Submission Bundle (Step 7):** Clicking **Submit story** packages **one `.zip` file** (`<ReferenceId>.zip`, e.g. `YB26-BF-0142.zip`) containing:
   - `<ReferenceId>/<ReferenceId>.json` (all 6 sections + metadata)
   - `<ReferenceId>/Assets/...` (supporting visuals)
   - `<ReferenceId>/Client_logo/...` (optional logo)
   - `<ReferenceId>/Featured_people/...` (optional featured person photo)
   Contributors upload that single `.zip` file to your **IBM Box File Request** link (`CONFIG.IBM_BOX_REQUEST_URL`) — keeping every story's JSON and media files 100% mapped together. *(If total media exceeds 250 MB or files were added in an earlier session, it falls back to `<ReferenceId>.json`.)*
4. **Live Leaderboard ([data/summary.json](data/summary.json)):** Reads sector counts from `CONFIG.SUMMARY_URL` (`./data/summary.json`).

## Configuration

Update `CONFIG` at the top of `<script>` in [index.html](index.html):

```javascript
const CONFIG = {
  IBM_BOX_REQUEST_URL: 'https://ibm.ent.box.com/f/512be919722d4c408a3653913229807c',
  IBM_BOX_HEAVY_MEDIA_URL: 'https://ibm.ent.box.com/f/8589e4e4858b4af5ae4a9eb7f7fbc185',
  MAX_BUNDLE_MB: 200,
  SUMMARY_URL: './data/summary.json'
};
```

## Running Locally

```powershell
python -m http.server 8080
```

Open `http://localhost:8080` in your browser.
