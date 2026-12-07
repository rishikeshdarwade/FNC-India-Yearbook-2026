<!doctype html>
<html lang="en" data-carbon-theme="g100">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>FNC India Yearbook 2026 · Submission Portal</title>
  <meta name="description" content="Contributor submission portal for the FNC India Yearbook 2026.">
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=IBM+Plex+Mono:wght@400;500&family=IBM+Plex+Sans:wght@300;400;500;600&family=IBM+Plex+Serif:ital,wght@0,400;1,400&display=swap" rel="stylesheet">
  <style>
/* ==========================================================================
   IBM Yearbook Submission Portal · contributor prototype
   Carbon Design System v11 foundations, hand-applied.

   Tokens use the same custom-property names @carbon/styles emits (--cds-*),
   so every rule below maps 1:1 onto the real package when this is ported
   to @carbon/react.

   1. Tokens (theme, spacing, motion, accents)
   2. Base + type
   3. 2x Grid
   4. Components (button, form, tag, tile, progress, notification, modal)
   5. UI shell
   6. Overview view
   7. Submission flow
   8. Box uploader
   9. Confirmation view
   10. Prototype bar, motion preferences
   ========================================================================== */

/* 1. Tokens ---------------------------------------------------------------- */
:root {
  /* spacing scale (2x grid) */
  --cds-spacing-01: .125rem; --cds-spacing-02: .25rem; --cds-spacing-03: .5rem;
  --cds-spacing-04: .75rem;  --cds-spacing-05: 1rem;   --cds-spacing-06: 1.5rem;
  --cds-spacing-07: 2rem;    --cds-spacing-08: 2.5rem; --cds-spacing-09: 3rem;
  --cds-spacing-10: 4rem;    --cds-spacing-11: 5rem;   --cds-spacing-12: 6rem;

  /* motion */
  --cds-duration-fast-01: 70ms;  --cds-duration-fast-02: 110ms;
  --cds-duration-moderate-01: 150ms; --cds-duration-moderate-02: 240ms;
  --cds-duration-slow-01: 400ms; --cds-duration-slow-02: 700ms;
  --ease-standard: cubic-bezier(.2, 0, .38, .9);
  --ease-entrance: cubic-bezier(0, 0, .38, .9);
  --ease-exit: cubic-bezier(.2, 0, 1, .9);
  --ease-expressive: cubic-bezier(.4, .14, .3, 1);
  --ease-expressive-entrance: cubic-bezier(0, 0, .3, 1);

  --font-sans: 'IBM Plex Sans', system-ui, -apple-system, 'Segoe UI', Roboto, 'Helvetica Neue', Arial, sans-serif;
  --font-mono: 'IBM Plex Mono', ui-monospace, 'SF Mono', Menlo, Consolas, monospace;
  --font-serif: 'IBM Plex Serif', Georgia, 'Times New Roman', serif;

  --shell-h: 3rem;
}

/* Gray 100 theme (default) */
:root, :root[data-carbon-theme="g100"] {
  color-scheme: dark;
  --cds-background: #161616; --cds-background-hover: rgba(141,141,141,.16);
  --cds-background-inverse: #f4f4f4; --cds-background-brand: #0f62fe;
  --cds-layer-01: #262626; --cds-layer-02: #393939; --cds-layer-03: #525252;
  --cds-layer-hover-01: #333333; --cds-layer-hover-02: #474747;
  --cds-layer-selected-01: #393939; --cds-layer-accent-01: #393939;
  --cds-field-01: #262626; --cds-field-02: #393939; --cds-field-hover-01: #333333;
  --cds-border-subtle-00: #393939; --cds-border-subtle-01: #525252;
  --cds-border-strong-01: #6f6f6f; --cds-border-interactive: #4589ff; --cds-border-inverse: #f4f4f4;
  --cds-text-primary: #f4f4f4; --cds-text-secondary: #c6c6c6; --cds-text-helper: #a8a8a8;
  --cds-text-placeholder: rgba(244,244,244,.4); --cds-text-error: #ff8389;
  --cds-text-inverse: #161616; --cds-text-on-color: #ffffff; --cds-text-disabled: rgba(244,244,244,.25);
  --cds-link-primary: #78a9ff; --cds-link-primary-hover: #a6c8ff;
  --cds-icon-primary: #f4f4f4; --cds-icon-secondary: #c6c6c6;
  --cds-support-error: #fa4d56; --cds-support-success: #42be65;
  --cds-support-warning: #f1c21b; --cds-support-info: #4589ff;
  --cds-focus: #ffffff; --cds-focus-inset: #161616; --cds-interactive: #4589ff;
  --cds-highlight: #001d6c; --cds-overlay: rgba(0,0,0,.65);
  --cds-skeleton-element: #393939;
  --cds-button-primary: #0f62fe; --cds-button-primary-hover: #0050e6; --cds-button-primary-active: #002d9c;
  --cds-button-secondary: #6f6f6f; --cds-button-secondary-hover: #5e5e5e;
  --cds-button-tertiary: #ffffff; --cds-button-tertiary-hover: #f4f4f4;
  --cds-button-disabled: rgba(141,141,141,.3);

  /* tags */
  --tag-blue-bg: #0043ce; --tag-blue-fg: #d0e2ff;
  --tag-purple-bg: #6929c4; --tag-purple-fg: #e8daff;
  --tag-teal-bg: #005d5d; --tag-teal-fg: #9ef0f0;
  --tag-magenta-bg: #9f1853; --tag-magenta-fg: #ffd6e8;
  --tag-cyan-bg: #00539a; --tag-cyan-fg: #bae6ff;
  --tag-green-bg: #0e6027; --tag-green-fg: #a7f0ba;
  --tag-gray-bg: #525252; --tag-gray-fg: #e0e0e0;
  --tag-red-bg: #a2191f; --tag-red-fg: #ffd7d9;

  /* accent highlights (Carbon palette, 40/50 grades for dark UI) */
  --accent-blue: #4589ff; --accent-purple: #a56eff; --accent-teal: #08bdba;
  --accent-magenta: #ff7eb6; --accent-cyan: #33b1ff; --accent-green: #42be65; --accent-yellow: #f1c21b;
  --grad-accent: linear-gradient(90deg, #4589ff 0%, #a56eff 55%, #ff7eb6 100%);
  --grad-text: linear-gradient(90deg, #78a9ff 0%, #be95ff 50%, #ff7eb6 100%);
  --hero-glow: radial-gradient(60rem 28rem at 85% -10%, rgba(15,98,254,.34), transparent 60%),
               radial-gradient(40rem 22rem at 105% 60%, rgba(138,63,252,.18), transparent 65%);
  --grid-line: rgba(255,255,255,.035);
  --shadow: 0 2px 6px rgba(0,0,0,.3);
  /* pictogram gradient stops */
  --g-blue-a: #4589ff; --g-blue-b: #be95ff;     --g-purple-a: #a56eff; --g-purple-b: #ff7eb6;
  --g-teal-a: #08bdba; --g-teal-b: #78a9ff;     --g-magenta-a: #ff7eb6; --g-magenta-b: #be95ff;
  --g-cyan-a: #33b1ff; --g-cyan-b: #3ddbd9;     --g-green-a: #42be65; --g-green-b: #3ddbd9;
  --g-yellow-a: #f1c21b; --g-yellow-b: #ff832b;
}

/* White theme */
:root[data-carbon-theme="white"] {
  color-scheme: light;
  --cds-background: #ffffff; --cds-background-hover: rgba(141,141,141,.12);
  --cds-background-inverse: #393939;
  --cds-layer-01: #f4f4f4; --cds-layer-02: #ffffff; --cds-layer-03: #f4f4f4;
  --cds-layer-hover-01: #e8e8e8; --cds-layer-hover-02: #e8e8e8;
  --cds-layer-selected-01: #e0e0e0; --cds-layer-accent-01: #e0e0e0;
  --cds-field-01: #f4f4f4; --cds-field-02: #ffffff; --cds-field-hover-01: #e8e8e8;
  --cds-border-subtle-00: #e0e0e0; --cds-border-subtle-01: #c6c6c6;
  --cds-border-strong-01: #8d8d8d; --cds-border-interactive: #0f62fe; --cds-border-inverse: #161616;
  --cds-text-primary: #161616; --cds-text-secondary: #525252; --cds-text-helper: #6f6f6f;
  --cds-text-placeholder: rgba(22,22,22,.4); --cds-text-error: #da1e28;
  --cds-text-inverse: #ffffff; --cds-text-disabled: rgba(22,22,22,.25);
  --cds-link-primary: #0f62fe; --cds-link-primary-hover: #0043ce;
  --cds-icon-primary: #161616; --cds-icon-secondary: #525252;
  --cds-support-error: #da1e28; --cds-support-success: #24a148;
  --cds-support-warning: #f1c21b; --cds-support-info: #0043ce;
  --cds-focus: #0f62fe; --cds-focus-inset: #ffffff; --cds-interactive: #0f62fe;
  --cds-highlight: #d0e2ff; --cds-overlay: rgba(22,22,22,.5);
  --cds-skeleton-element: #c6c6c6;
  --cds-button-secondary: #393939; --cds-button-secondary-hover: #474747;
  --cds-button-tertiary: #0f62fe; --cds-button-tertiary-hover: #0050e6;
  --cds-button-disabled: #c6c6c6;

  --tag-blue-bg: #d0e2ff; --tag-blue-fg: #0043ce;
  --tag-purple-bg: #e8daff; --tag-purple-fg: #6929c4;
  --tag-teal-bg: #9ef0f0; --tag-teal-fg: #005d5d;
  --tag-magenta-bg: #ffd6e8; --tag-magenta-fg: #9f1853;
  --tag-cyan-bg: #bae6ff; --tag-cyan-fg: #00539a;
  --tag-green-bg: #a7f0ba; --tag-green-fg: #0e6027;
  --tag-gray-bg: #e0e0e0; --tag-gray-fg: #161616;
  --tag-red-bg: #ffd7d9; --tag-red-fg: #a2191f;

  --accent-blue: #0f62fe; --accent-purple: #8a3ffc; --accent-teal: #007d79;
  --accent-magenta: #d02670; --accent-cyan: #0072c3; --accent-green: #198038; --accent-yellow: #8e6a00;
  --grad-accent: linear-gradient(90deg, #0f62fe 0%, #8a3ffc 55%, #d02670 100%);
  --grad-text: linear-gradient(90deg, #0f62fe 0%, #8a3ffc 50%, #d02670 100%);
  --hero-glow: radial-gradient(60rem 28rem at 85% -10%, rgba(15,98,254,.14), transparent 60%),
               radial-gradient(40rem 22rem at 105% 60%, rgba(138,63,252,.10), transparent 65%);
  --grid-line: rgba(0,0,0,.04);
  --shadow: 0 2px 6px rgba(0,0,0,.2);
  --g-blue-a: #0f62fe; --g-blue-b: #8a3ffc;     --g-purple-a: #8a3ffc; --g-purple-b: #d02670;
  --g-teal-a: #007d79; --g-teal-b: #0f62fe;     --g-magenta-a: #d02670; --g-magenta-b: #8a3ffc;
  --g-cyan-a: #0072c3; --g-cyan-b: #009d9a;     --g-green-a: #198038; --g-green-b: #007d79;
  --g-yellow-a: #b28600; --g-yellow-b: #ba4e00;
}

.tone-blue { --tone: var(--accent-blue); }     .tone-purple { --tone: var(--accent-purple); }
.tone-teal { --tone: var(--accent-teal); }     .tone-magenta { --tone: var(--accent-magenta); }
.tone-cyan { --tone: var(--accent-cyan); }     .tone-green { --tone: var(--accent-green); }
.tone-yellow { --tone: var(--accent-yellow); }

/* 2. Base + type ----------------------------------------------------------- */
*, *::before, *::after { box-sizing: border-box; }
html { -webkit-text-size-adjust: 100%; scroll-padding-top: calc(var(--shell-h) + 1.5rem); }
body {
  margin: 0; min-height: 100vh; display: flex; flex-direction: column;
  font-family: var(--font-sans); font-size: .875rem; line-height: 1.43; letter-spacing: .16px;
  color: var(--cds-text-primary); background: var(--cds-background);
  -webkit-font-smoothing: antialiased; -moz-osx-font-smoothing: grayscale;
  transition: background-color var(--cds-duration-moderate-02) var(--ease-standard);
}
main { flex: 1; padding-top: var(--shell-h); outline: none; }
h1, h2, h3, h4, p, ul, ol, dl, dd, figure, blockquote, fieldset { margin: 0; padding: 0; }
ul, ol { list-style: none; }
fieldset { border: 0; min-width: 0; }
button, input, select, textarea { font: inherit; letter-spacing: inherit; color: inherit; }
button { cursor: pointer; }
img, svg, video { display: block; max-width: 100%; }
.icon { flex: none; }
a { color: var(--cds-link-primary); text-decoration: none; }
a:hover { color: var(--cds-link-primary-hover); text-decoration: underline; }
:focus-visible { outline: 2px solid var(--cds-focus); outline-offset: 1px; }

.sr-only { position: absolute; width: 1px; height: 1px; overflow: hidden; clip: rect(0 0 0 0); white-space: nowrap; }
.skip-link { position: fixed; top: -4rem; left: 0; z-index: 9999; padding: .75rem 1rem; background: var(--cds-background-inverse); color: var(--cds-text-inverse); }
.skip-link:focus { top: 0; }

/* Carbon type tokens used in this prototype */
.eyebrow { font-family: var(--font-mono); font-size: .75rem; line-height: 1.34; letter-spacing: .32px; text-transform: uppercase; color: var(--cds-text-secondary); }
.t-heading-03 { font-size: 1.25rem; line-height: 1.4; font-weight: 400; letter-spacing: 0; }
.t-heading-04 { font-size: 1.75rem; line-height: 1.29; font-weight: 400; letter-spacing: 0; }
.t-heading-05 { font-size: 2rem; line-height: 1.25; font-weight: 300; letter-spacing: 0; }
.t-body-02 { font-size: 1rem; line-height: 1.5; letter-spacing: 0; }
.t-label { font-size: .75rem; line-height: 1.34; letter-spacing: .32px; color: var(--cds-text-secondary); }
.muted { color: var(--cds-text-secondary); }
.helper-color { color: var(--cds-text-helper); }
.mono { font-family: var(--font-mono); }
.link { color: var(--cds-link-primary); background: none; border: 0; padding: 0; display: inline-flex; align-items: center; gap: .25rem; }
.link:hover { color: var(--cds-link-primary-hover); text-decoration: underline; }
.grad-text { background: var(--grad-text); -webkit-background-clip: text; background-clip: text; color: transparent; }

/* 3. 2x Grid: 4 / 8 / 16 columns at sm / md / lg ---------------------------- */
.grid {
  width: 100%; max-width: 99rem; margin-inline: auto; padding-inline: 1rem;
  display: grid; grid-template-columns: repeat(4, minmax(0, 1fr)); column-gap: 1rem;
}
.col-full { grid-column: 1 / -1; }
@media (min-width: 42rem) { .grid { grid-template-columns: repeat(8, minmax(0, 1fr)); column-gap: 2rem; padding-inline: 2rem; } }
@media (min-width: 66rem) { .grid { grid-template-columns: repeat(16, minmax(0, 1fr)); } }

/* 4. Components ------------------------------------------------------------ */

/* Button */
.btn {
  position: relative; display: inline-flex; align-items: center; justify-content: space-between; gap: 1rem;
  min-height: 3rem; padding: 0 1rem; min-width: 10rem; max-width: 20rem;
  border: 1px solid transparent; border-radius: 0; background: none;
  font-size: .875rem; line-height: 1.29; letter-spacing: .16px; text-align: left; text-decoration: none; white-space: nowrap;
  transition: background-color var(--cds-duration-fast-01) var(--ease-standard), color var(--cds-duration-fast-01), border-color var(--cds-duration-fast-01);
}
.btn:hover { text-decoration: none; }
.btn .icon { transition: transform var(--cds-duration-moderate-01) var(--ease-standard); }
.btn:hover .icon--fwd { transform: translateX(4px); }
.btn:hover .icon--back { transform: translateX(-4px); }
.btn:focus-visible { outline: none; border-color: var(--cds-focus); box-shadow: inset 0 0 0 1px var(--cds-focus), inset 0 0 0 2px var(--cds-background); }
.btn--primary { background: var(--cds-button-primary); color: var(--cds-text-on-color); }
.btn--primary:hover { background: var(--cds-button-primary-hover); color: var(--cds-text-on-color); }
.btn--primary:active { background: var(--cds-button-primary-active); }
.btn--secondary { background: var(--cds-button-secondary); color: var(--cds-text-on-color); }
.btn--secondary:hover { background: var(--cds-button-secondary-hover); color: var(--cds-text-on-color); }
.btn--tertiary { border-color: var(--cds-button-tertiary); color: var(--cds-button-tertiary); }
.btn--tertiary:hover { background: var(--cds-button-tertiary-hover); color: var(--cds-text-inverse); }
.btn--ghost { color: var(--cds-link-primary); min-width: 0; }
.btn--ghost:hover { background: var(--cds-background-hover); color: var(--cds-link-primary-hover); }
.btn--md { min-height: 2.5rem; }
.btn--sm { min-height: 2rem; min-width: 0; }
.btn--icon { min-width: 0; width: 2.5rem; min-height: 2.5rem; padding: 0; justify-content: center; color: var(--cds-icon-primary); }
.btn--icon:hover { background: var(--cds-background-hover); }
.btn[disabled] { background: var(--cds-button-disabled); color: var(--cds-text-disabled); cursor: not-allowed; border-color: transparent; }
.btn-set { display: flex; }
.btn__short { display: none; }
.btn-set .btn { flex: 1 1 50%; max-width: 14rem; }

/* Form */
.form { display: grid; gap: var(--cds-spacing-07); }
.form__row { display: grid; gap: var(--cds-spacing-07) var(--cds-spacing-05); }
@media (min-width: 42rem) { .form__row--2 { grid-template-columns: 1fr 1fr; } }
.field__top { display: flex; align-items: flex-end; justify-content: space-between; gap: 1rem; margin-bottom: .5rem; }
.label { display: inline-flex; align-items: center; gap: .375rem; font-size: .75rem; line-height: 1.34; letter-spacing: .32px; color: var(--cds-text-secondary); }
.label .opt { color: var(--cds-text-helper); }
.label__ok { display: inline-flex; color: var(--cds-support-success); transform: scale(0); opacity: 0; transition: transform var(--cds-duration-moderate-02) var(--ease-expressive-entrance), opacity var(--cds-duration-moderate-01); }
.is-done > .label__ok, .label.is-done .label__ok { transform: scale(1); opacity: 1; }
.counter { font-size: .75rem; letter-spacing: .32px; color: var(--cds-text-secondary); font-variant-numeric: tabular-nums; white-space: nowrap; }
.counter.is-good { color: var(--cds-support-success); }
.counter.is-over { color: var(--cds-support-warning); }
.helper { margin-top: .25rem; font-size: .75rem; line-height: 1.34; letter-spacing: .32px; color: var(--cds-text-helper); }
.helper:empty { display: none; }
.input {
  display: block; width: 100%; height: 2.5rem; padding: 0 1rem;
  background: var(--cds-field-01); color: var(--cds-text-primary);
  border: 0; border-bottom: 1px solid var(--cds-border-strong-01); border-radius: 0;
  outline: 2px solid transparent; outline-offset: -2px;
  transition: background-color var(--cds-duration-fast-01) var(--ease-standard), outline-color var(--cds-duration-fast-01);
}
.input::placeholder { color: var(--cds-text-placeholder); opacity: 1; }
.input:focus { outline-color: var(--cds-focus); }
textarea.input { height: auto; min-height: 6rem; padding: .6875rem 1rem; resize: vertical; line-height: 1.43; }
.field.is-invalid .input { outline-color: var(--cds-support-error); }
.field.is-invalid .helper { color: var(--cds-text-error); }
.select { position: relative; }
.select__el { appearance: none; -webkit-appearance: none; padding-right: 3rem; cursor: pointer; }
.select__el:hover { background: var(--cds-field-hover-01); }
.select__el:invalid, .select__el.is-empty { color: var(--cds-text-placeholder); }
.select__el option { color: var(--cds-text-primary); background: var(--cds-layer-01); }
.select__chev { position: absolute; right: 1rem; top: 50%; transform: translateY(-50%); pointer-events: none; color: var(--cds-icon-primary); }

/* Radio button */
.radios { display: flex; flex-wrap: wrap; gap: .75rem 1.5rem; }
.radios--v { flex-direction: column; gap: .75rem; }
.radio { position: relative; display: inline-flex; align-items: center; gap: .625rem; cursor: pointer; min-height: 1.5rem; }
.radio input { position: absolute; opacity: 0; width: 1px; height: 1px; }
.radio__dot { flex: none; width: 1.125rem; height: 1.125rem; border: 1px solid var(--cds-icon-primary); border-radius: 50%; display: grid; place-items: center; }
.radio__dot::after { content: ""; width: .5rem; height: .5rem; border-radius: 50%; background: var(--cds-icon-primary); transform: scale(0); transition: transform var(--cds-duration-fast-02) var(--ease-standard); }
.radio input:checked + .radio__dot::after { transform: scale(1); }
.radio input:focus-visible + .radio__dot { outline: 2px solid var(--cds-focus); outline-offset: 1.5px; }

/* Radio tile (theme picker) */
.ttiles { display: grid; gap: .25rem; }
@media (min-width: 42rem) { .ttiles { grid-template-columns: 1fr 1fr; } }
.ttile {
  position: relative; display: block; min-height: 6.5rem; padding: 1rem 3rem 1rem 1rem; cursor: pointer;
  background: var(--cds-layer-01); border: 1px solid transparent;
  transition: background-color var(--cds-duration-fast-01) var(--ease-standard), border-color var(--cds-duration-fast-02);
}
.ttile:hover { background: var(--cds-layer-hover-01); }
.ttile input { position: absolute; opacity: 0; width: 1px; height: 1px; }
.ttile:focus-within { outline: 2px solid var(--cds-focus); outline-offset: -2px; }
.ttile.is-selected { border-color: var(--cds-border-inverse); }
.ttile__bar { display: block; width: 1.5rem; height: .25rem; background: var(--tone); margin-bottom: .75rem; transition: width var(--cds-duration-moderate-02) var(--ease-expressive); }
.ttile:hover .ttile__bar, .ttile.is-selected .ttile__bar { width: 3rem; }
.ttile__name { display: block; font-weight: 600; }
.ttile__sub { display: block; margin-top: .25rem; font-size: .75rem; letter-spacing: .32px; color: var(--cds-text-secondary); }
.ttile__check { position: absolute; top: 1rem; right: 1rem; color: var(--cds-icon-primary); }
.ttile:not(.is-selected) .ttile__check .on, .ttile.is-selected .ttile__check .off { display: none; }
.ttile.is-selected .ttile__check { animation: pop var(--cds-duration-moderate-02) var(--ease-expressive-entrance); }

/* Tag */
.tag { display: inline-flex; align-items: center; gap: .25rem; min-height: 1.5rem; padding: 0 .5rem; border-radius: .9375rem; font-size: .75rem; line-height: 1.34; letter-spacing: .32px; white-space: nowrap; background: var(--tag-gray-bg); color: var(--tag-gray-fg); border: 0; }
.tag--blue { background: var(--tag-blue-bg); color: var(--tag-blue-fg); }
.tag--purple { background: var(--tag-purple-bg); color: var(--tag-purple-fg); }
.tag--teal { background: var(--tag-teal-bg); color: var(--tag-teal-fg); }
.tag--magenta { background: var(--tag-magenta-bg); color: var(--tag-magenta-fg); }
.tag--cyan { background: var(--tag-cyan-bg); color: var(--tag-cyan-fg); }
.tag--green { background: var(--tag-green-bg); color: var(--tag-green-fg); }
.tag--red { background: var(--tag-red-bg); color: var(--tag-red-fg); }
.tag--outline { background: transparent; color: var(--cds-text-secondary); box-shadow: inset 0 0 0 1px var(--cds-border-strong-01); }
.tag__x { display: inline-grid; place-items: center; width: 1.25rem; height: 1.25rem; margin-right: -.375rem; border: 0; border-radius: 50%; background: none; color: inherit; padding: 0; }
.tag__x:hover { background: rgba(141,141,141,.35); }
/* selectable tag (sub-topic chips) */
.chips { display: flex; flex-wrap: wrap; gap: .5rem; }
.chip { min-height: 2rem; padding: 0 .75rem; border-radius: 1rem; border: 1px solid var(--cds-border-strong-01); background: transparent; color: var(--cds-text-primary); font-size: .75rem; letter-spacing: .32px; transition: background-color var(--cds-duration-fast-01), border-color var(--cds-duration-fast-01), color var(--cds-duration-fast-01); }
.chip:hover { background: var(--cds-layer-hover-01); }
.chip[aria-pressed="true"] { background: var(--cds-background-inverse); border-color: var(--cds-background-inverse); color: var(--cds-text-inverse); }

/* Tile */
.tile { background: var(--cds-layer-01); padding: var(--cds-spacing-05); }
@media (min-width: 42rem) { .tile { padding: var(--cds-spacing-06); } }
.tile__head { display: flex; align-items: flex-start; justify-content: space-between; gap: 1rem; margin-bottom: var(--cds-spacing-06); }
.tile__head h2 { font-size: 1.25rem; line-height: 1.4; font-weight: 400; letter-spacing: 0; }
.tile__head p { margin-top: .25rem; }

/* Progress bar */
.pbar { height: .5rem; background: var(--cds-layer-accent-01); overflow: hidden; }
.pbar--sm { height: .25rem; }
.pbar__fill { height: 100%; width: 0; background: var(--cds-interactive); transition: width var(--cds-duration-slow-01) var(--ease-expressive); }
.pbar--grad .pbar__fill { background: var(--grad-accent); }
.pbar--success .pbar__fill { background: var(--cds-support-success); }
.pbar--error .pbar__fill { background: var(--cds-support-error); }

/* Status icons (progress indicator set) */
.st { flex: none; }
.st--done, .st--current { color: var(--cds-interactive); }
.st--todo { color: var(--cds-icon-secondary); }
.st--ok { color: var(--cds-support-success); }
.st--warn { color: var(--cds-support-warning); }
.st--err { color: var(--cds-support-error); }

/* Notification (inline) */
.note { display: flex; gap: .75rem; padding: .875rem 1rem; background: var(--cds-layer-01); border-left: 3px solid var(--cds-support-info); box-shadow: inset 0 0 0 1px var(--cds-border-subtle-00); }
.note--success { border-left-color: var(--cds-support-success); }
.note--warning { border-left-color: var(--cds-support-warning); }
.note--error { border-left-color: var(--cds-support-error); }
.note__icon { margin-top: 1px; color: var(--cds-support-info); }
.note--success .note__icon { color: var(--cds-support-success); }
.note--warning .note__icon { color: var(--cds-support-warning); }
.note--error .note__icon { color: var(--cds-support-error); }
.note__title { font-weight: 600; }
.note__body { color: var(--cds-text-primary); }
.note__body ul { margin-top: .5rem; display: grid; gap: .25rem; }

/* Toast */
.toasts { position: fixed; top: calc(var(--shell-h) + .5rem); right: .5rem; z-index: 800; display: grid; gap: .5rem; width: min(22rem, calc(100vw - 1rem)); pointer-events: none; }
.toast { pointer-events: auto; display: flex; gap: .75rem; padding: .875rem .5rem .875rem 1rem; background: var(--cds-layer-02); border-left: 3px solid var(--cds-support-info); box-shadow: var(--shadow); animation: toastIn var(--cds-duration-moderate-02) var(--ease-expressive-entrance) both; }
.toast.is-leaving { animation: toastOut var(--cds-duration-moderate-01) var(--ease-exit) both; }
.toast--success { border-left-color: var(--cds-support-success); }
.toast--warning { border-left-color: var(--cds-support-warning); }
.toast--error { border-left-color: var(--cds-support-error); }
.toast__icon { margin-top: 1px; color: var(--cds-support-info); }
.toast--success .toast__icon { color: var(--cds-support-success); }
.toast--error .toast__icon { color: var(--cds-support-error); }
.toast__body { flex: 1; min-width: 0; }
.toast__title { font-weight: 600; }
.toast__sub { color: var(--cds-text-secondary); margin-top: .125rem; }
.toast__x { align-self: flex-start; width: 2rem; height: 2rem; margin: -.375rem 0; display: grid; place-items: center; background: none; border: 0; color: var(--cds-icon-primary); }
.toast__x:hover { background: var(--cds-layer-hover-02); }
/* Achievement toast */

/* Badge medal */

/* Modal */
.modal { position: fixed; inset: 0; z-index: 900; display: grid; place-items: center; padding: 1rem; background: var(--cds-overlay); animation: fade var(--cds-duration-moderate-02) var(--ease-entrance) both; }
.modal__box { width: min(48rem, 100%); max-height: calc(100vh - 2rem); display: flex; flex-direction: column; background: var(--cds-layer-01); animation: rise var(--cds-duration-moderate-02) var(--ease-expressive-entrance) both; }
.modal__head { display: flex; justify-content: space-between; align-items: flex-start; gap: 1rem; padding: 1rem 0 1rem 1rem; }
.modal__head h2 { font-size: 1.25rem; font-weight: 400; letter-spacing: 0; overflow-wrap: anywhere; }
.modal__x { flex: none; width: 3rem; height: 3rem; margin-top: -1rem; display: grid; place-items: center; background: none; border: 0; color: var(--cds-icon-primary); }
.modal__x:hover { background: var(--cds-layer-hover-01); }
.modal__body { padding: 0 1rem 1.5rem; overflow: auto; }
.modal__media { background: #000; display: grid; place-items: center; min-height: 12rem; }
.modal__media img, .modal__media video { max-height: 60vh; width: auto; margin: auto; }
.modal__media audio { width: 100%; margin: 2rem 1rem; }

/* Inline loading spinner */
.spin { width: 1rem; height: 1rem; animation: spin 690ms linear infinite; }

/* Section header */
.sec { padding-block: var(--cds-spacing-09) 0; }
.sec-head { grid-column: 1 / -1; display: flex; flex-wrap: wrap; align-items: flex-end; justify-content: space-between; gap: .5rem 1.5rem; margin-bottom: var(--cds-spacing-06); }
.sec-head h2 { font-size: 1.75rem; line-height: 1.29; font-weight: 400; letter-spacing: 0; }
.sec-head p { margin-top: .25rem; color: var(--cds-text-secondary); }

/* 5. UI shell -------------------------------------------------------------- */
.hdr { position: fixed; inset: 0 0 auto 0; z-index: 700; height: var(--shell-h); display: flex; align-items: center; background: var(--cds-background); border-bottom: 1px solid var(--cds-border-subtle-00); }
.hdr__menu { width: 3rem; height: 3rem; display: grid; place-items: center; background: none; border: 0; color: var(--cds-icon-primary); }
.hdr__menu:hover, .hdr__action:hover { background: var(--cds-background-hover); }
.hdr__name { display: flex; align-items: center; gap: .25rem; height: 100%; padding: 0 1.5rem 0 .5rem; font-weight: 600; color: var(--cds-text-primary); white-space: nowrap; }
.hdr__name:hover { color: var(--cds-text-primary); text-decoration: none; }
.hdr__name span { font-weight: 400; }
.hdr__edition { display: none; margin-left: .75rem; padding-left: .75rem; border-left: 1px solid var(--cds-border-subtle-01); color: var(--cds-text-secondary); font-weight: 400; }
.hdr__nav { display: none; height: 100%; }
.hdr__nav a { position: relative; display: flex; align-items: center; height: 100%; padding: 0 1rem; color: var(--cds-text-secondary); border: 2px solid transparent; transition: background-color var(--cds-duration-fast-02), color var(--cds-duration-fast-02); }
.hdr__nav a:hover { background: var(--cds-background-hover); color: var(--cds-text-primary); text-decoration: none; }
.hdr__nav a[aria-current="page"] { color: var(--cds-text-primary); }
.hdr__nav a[aria-current="page"]::after { content: ""; position: absolute; left: -2px; right: -2px; bottom: -2px; height: 3px; background: var(--cds-border-interactive); }
.hdr__nav a:focus-visible { outline: none; border-color: var(--cds-focus); }
.hdr__global { margin-left: auto; display: flex; align-items: center; height: 100%; }
.hdr__action { width: 3rem; height: 3rem; display: grid; place-items: center; background: none; border: 0; color: var(--cds-icon-primary); }
@media (min-width: 66rem) {
  .hdr__menu { display: none; } .hdr__name { padding-left: 1rem; } .hdr__nav { display: flex; } .hdr__edition { display: inline; }
}
@media (min-width: 42rem) { .hdr__name { padding-right: 2rem; } }

.sidenav { position: fixed; inset: var(--shell-h) 0 0 0; z-index: 690; background: var(--cds-overlay); animation: fade var(--cds-duration-moderate-01) both; }
.sidenav__panel { width: 16rem; height: 100%; padding-top: 1rem; background: var(--cds-background); border-right: 1px solid var(--cds-border-subtle-00); animation: slideR var(--cds-duration-moderate-02) var(--ease-expressive-entrance) both; }
.sidenav a { display: flex; align-items: center; min-height: 2.5rem; padding: 0 1rem; color: var(--cds-text-secondary); font-weight: 600; border-left: 3px solid transparent; }
.sidenav a:hover { background: var(--cds-background-hover); color: var(--cds-text-primary); text-decoration: none; }
.sidenav a[aria-current="page"] { border-left-color: var(--cds-border-interactive); color: var(--cds-text-primary); background: var(--cds-layer-selected-01); }

/* 6. Overview -------------------------------------------------------------- */
/* fill-mode must not be forwards/both: a held transform on this wrapper disables backdrop-filter for everything inside it */
.view { animation: viewIn var(--cds-duration-slow-01) var(--ease-expressive-entrance) backwards; padding-bottom: var(--cds-spacing-10); }

.hero { position: relative; padding-block: var(--cds-spacing-09) var(--cds-spacing-09); border-bottom: 1px solid var(--cds-border-subtle-00); overflow: hidden; isolation: isolate; }

.hero .grid { row-gap: var(--cds-spacing-07); align-items: end; }
.hero__copy { grid-column: 1 / -1; }
.hero__title { margin-top: var(--cds-spacing-05); font-size: clamp(2rem, 1.2rem + 3.6vw, 3.75rem); line-height: 1.17; font-weight: 300; letter-spacing: 0; }
.hero__lede { margin-top: var(--cds-spacing-06); max-width: 40rem; font-size: 1rem; line-height: 1.5; letter-spacing: 0; color: var(--cds-text-secondary); }
.hero__cta { display: flex; flex-wrap: wrap; gap: 1rem; margin-top: var(--cds-spacing-07); }
.hero__cta .btn { min-width: 13rem; }
@media (min-width: 66rem) {
  .hero { padding-block: var(--cds-spacing-10) var(--cds-spacing-10); }
  .hero__copy { grid-column: 1 / span 9; } .hero__art { grid-column: 10 / -1; margin: 0; }
}

/* Timeline tracker (horizontal progress indicator + detail panel) */
.tl { grid-column: 1 / -1; min-width: 0; }
.tl__scroller { overflow-x: auto; scroll-snap-type: x proximity; scrollbar-width: thin; margin-inline: -1rem; padding-inline: 1rem; padding-bottom: .5rem; }
.tl__track { display: grid; grid-auto-flow: column; grid-auto-columns: minmax(9.25rem, 1fr); }
.tl__item { scroll-snap-align: start; min-width: 0; }
.tl__btn { position: relative; display: flex; flex-direction: column; gap: .25rem; width: 100%; height: 100%; min-height: 8.5rem; padding: .75rem .75rem 1rem; text-align: left; background: none; border: 0; border-top: 2px solid var(--cds-border-subtle-01);
  transition: background-color var(--cds-duration-fast-02) var(--ease-standard); }
.tl__btn:hover { background: var(--cds-layer-hover-01); }
.tl__btn:focus-visible { outline-offset: -2px; }
.is-done > .tl__btn, .is-current > .tl__btn { border-top-color: var(--tone, var(--cds-interactive)); }
.tl__btn[aria-pressed="true"] { background: var(--cds-layer-01); }
.tl__btn[aria-pressed="true"]::after { content: ""; position: absolute; left: 0; right: 0; bottom: 0; height: 2px; background: var(--tone, var(--cds-interactive)); animation: growX var(--cds-duration-moderate-02) var(--ease-expressive) both; transform-origin: left; }
.tl__top { display: flex; align-items: center; gap: .5rem; min-height: 1.25rem; }
.tl__top .st { color: var(--tone, var(--cds-interactive)); }
.is-upcoming .tl__top .st { color: var(--cds-icon-secondary); }
.is-current .tl__top .st { animation: pulse 2s var(--ease-standard) infinite; border-radius: 50%; }
.tl__n { font-family: var(--font-mono); font-size: .75rem; color: var(--cds-text-helper); }
.tl__date { margin-top: .5rem; font-size: 1.125rem; line-height: 1.4; font-weight: 300; letter-spacing: 0; color: var(--cds-text-primary); white-space: nowrap; }
.is-upcoming .tl__date { color: var(--cds-text-secondary); }
.tl__title { color: var(--cds-text-secondary); line-height: 1.29; }
.tl__btn[aria-pressed="true"] .tl__title, .is-current .tl__title { color: var(--cds-text-primary); }
.tl__flag { margin-top: auto; padding-top: .5rem; }
.tl__detail { display: grid; gap: var(--cds-spacing-06); margin-top: 1px; padding: var(--cds-spacing-06); background: var(--cds-layer-01); border-left: 3px solid var(--tone, var(--cds-interactive)); animation: detailIn var(--cds-duration-moderate-02) var(--ease-expressive-entrance) both; }
.tl__when { font-size: 2rem; line-height: 1.25; font-weight: 300; letter-spacing: 0; white-space: nowrap; }
.tl__what h3 { font-size: 1.25rem; line-height: 1.4; font-weight: 400; letter-spacing: 0; }
.tl__what p { margin-top: .5rem; max-width: 40rem; color: var(--cds-text-secondary); font-size: 1rem; line-height: 1.5; letter-spacing: 0; }
.tl__who dt { font-size: .75rem; letter-spacing: .32px; color: var(--cds-text-secondary); }
.tl__who dd { margin-top: .25rem; margin-bottom: 1rem; }
@media (min-width: 42rem) { .tl__scroller { margin-inline: -2rem; padding-inline: 2rem; } .tl__detail { grid-template-columns: 11rem 1fr; } .tl__who { grid-column: 2; } }
@media (min-width: 66rem) { .tl__detail { grid-template-columns: 12rem minmax(0, 1fr) 15rem; padding: var(--cds-spacing-07); } .tl__who { grid-column: auto; } }

/* Progress tile + leaderboard row */
.ov-row { row-gap: var(--cds-spacing-07); align-items: start; }
.ptile, .board { grid-column: 1 / -1; }
@media (min-width: 66rem) { .ptile { grid-column: 1 / span 7; } .board { grid-column: 8 / -1; } }
.ptile__top { display: flex; align-items: center; gap: 1.5rem; }
.ring { position: relative; flex: none; width: 7.5rem; height: 7.5rem; }
.ring svg { transform: rotate(-90deg); }
.ring__track { stroke: var(--cds-layer-accent-01); }
.ring__val { stroke-linecap: butt; transition: stroke-dashoffset var(--cds-duration-slow-02) var(--ease-expressive); }
.ring__num { position: absolute; inset: 0; display: grid; place-items: center; font-size: 2rem; font-weight: 300; letter-spacing: 0; font-variant-numeric: tabular-nums; }
.ring__num small { font-size: .875rem; color: var(--cds-text-secondary); margin-left: 1px; }
.ptile__title { font-size: 1rem; line-height: 1.375; font-weight: 600; letter-spacing: 0; overflow-wrap: anywhere; }
.slist { margin-top: var(--cds-spacing-06); border-top: 1px solid var(--cds-border-subtle-01); }
.slist__row { display: flex; align-items: center; gap: .75rem; width: 100%; min-height: 3rem; padding: 0 .5rem 0 0; text-align: left; background: none; border: 0; border-bottom: 1px solid var(--cds-border-subtle-01); color: var(--cds-text-primary); transition: background-color var(--cds-duration-fast-01), padding var(--cds-duration-moderate-01) var(--ease-standard); }
.slist__row:hover { background: var(--cds-layer-hover-01); padding-left: .5rem; }
.slist__row span:nth-child(2) { flex: 1; }
.slist__row .count { font-size: .75rem; letter-spacing: .32px; color: var(--cds-text-secondary); font-variant-numeric: tabular-nums; }
.slist__row .icon { color: var(--cds-icon-secondary); }

.board__list { border-top: 1px solid var(--cds-border-subtle-01); }
.board__row { display: grid; grid-template-columns: 2rem minmax(0, 1fr) auto; align-items: center; gap: .25rem 1rem; padding: .75rem .75rem .75rem .5rem; border-bottom: 1px solid var(--cds-border-subtle-01); border-left: 3px solid transparent; animation: rowIn var(--cds-duration-slow-01) var(--ease-expressive-entrance) both; animation-delay: calc(var(--i) * 45ms); }
.board__row.is-me { background: var(--cds-layer-selected-01); border-left-color: var(--cds-border-interactive); }
.board__rank { font-family: var(--font-mono); color: var(--cds-text-secondary); text-align: center; }
.board__row:nth-child(1) .board__rank { color: var(--accent-yellow); }
.board__name { display: flex; flex-wrap: wrap; align-items: center; gap: .25rem .5rem; }
.board__meta { font-size: .75rem; letter-spacing: .32px; color: var(--cds-text-secondary); }
.board__pts { text-align: right; font-variant-numeric: tabular-nums; }
.board__pts b { font-size: 1rem; font-weight: 600; letter-spacing: 0; }
.board__pts small { display: block; font-size: .75rem; letter-spacing: .32px; color: var(--cds-text-secondary); }
.board__bar { grid-column: 2 / -1; display: flex; height: .25rem; background: var(--cds-layer-accent-01); }
.is-me .board__bar { background: var(--cds-layer-03); }
.board__bar i { display: block; height: 100%; width: 0; background: var(--cds-interactive); transition: width var(--cds-duration-slow-02) var(--ease-expressive); }
.board__bar i.pending { background: repeating-linear-gradient(135deg, var(--accent-purple) 0 3px, transparent 3px 6px); }
.board__row:nth-child(1) .board__bar i:first-child { background: var(--grad-accent); }
.board__empty { padding: 2rem 0; color: var(--cds-text-secondary); }

/* Stories table */
.stories { grid-column: 1 / -1; background: var(--cds-layer-01); }
.stories__row { display: grid; grid-template-columns: minmax(0, 1fr) auto; gap: .25rem 1rem; align-items: center; padding: .875rem 1rem; border-bottom: 1px solid var(--cds-border-subtle-01); }
.stories__row:last-child { border-bottom: 0; }
.stories__title { font-weight: 600; overflow-wrap: anywhere; }
.stories__meta { display: flex; flex-wrap: wrap; gap: .5rem 1rem; align-items: center; font-size: .75rem; letter-spacing: .32px; color: var(--cds-text-secondary); }

/* Achievements */

/* 7. Submission flow ------------------------------------------------------- */
.flow__head { padding-block: var(--cds-spacing-07) var(--cds-spacing-06); border-bottom: 1px solid var(--cds-border-subtle-00); background: linear-gradient(180deg, var(--cds-layer-01) -180%, transparent 100%); }
.crumbs { display: flex; gap: .5rem; align-items: center; font-size: .875rem; color: var(--cds-text-secondary); }
.flow__titlerow { display: flex; flex-wrap: wrap; align-items: flex-end; justify-content: space-between; gap: 1rem 2rem; margin-top: var(--cds-spacing-05); }
.flow__title { font-size: 1.75rem; line-height: 1.29; font-weight: 300; letter-spacing: 0; overflow-wrap: anywhere; max-width: 48rem; }
.flow__stat { display: flex; align-items: center; gap: 1rem; color: var(--cds-text-secondary); white-space: nowrap; }
.saved { display: inline-flex; align-items: center; gap: .375rem; font-size: .75rem; letter-spacing: .32px; }
.saved .st { color: var(--cds-support-success); }
.saved.is-saving .st { display: none; }
.flow__progress { display: flex; align-items: center; gap: 1rem; margin-top: var(--cds-spacing-05); }
.flow__progress .pbar { flex: 1; }
.flow__progress b { font-weight: 600; font-variant-numeric: tabular-nums; min-width: 2.75rem; text-align: right; }

.flow { padding-top: var(--cds-spacing-07); row-gap: var(--cds-spacing-07); align-items: start; }
.flow__nav, .flow__main, .flow__rail { grid-column: 1 / -1; min-width: 0; }
@media (min-width: 66rem) {
  .flow__nav { grid-column: 1 / span 3; position: sticky; top: calc(var(--shell-h) + 2rem); }
  .flow__main { grid-column: 4 / span 8; }
  .flow__rail { grid-column: 12 / -1; position: sticky; top: calc(var(--shell-h) + 2rem); }
}
@media (min-width: 82rem) { .flow__main { grid-column: 4 / span 7; } }

/* Progress indicator: vertical at lg+, compact segments below */
.pi { display: none; }
.pi__step { position: relative; display: flex; width: 100%; min-height: 3.75rem; padding: 0 .5rem 0 0; text-align: left; background: none; border: 0; border-left: 1px solid var(--cds-border-subtle-01); color: var(--cds-text-primary); transition: background-color var(--cds-duration-fast-01); }
.pi__step:hover { background: var(--cds-background-hover); }
.pi__step.is-done, .pi__step.is-current { border-left-color: var(--cds-interactive); }
.pi__step.is-current { box-shadow: inset 1px 0 0 var(--cds-interactive); }
.pi__step .st { margin: .625rem .5rem 0 .75rem; }
.pi__text { padding-top: .5rem; }
.pi__label { display: block; line-height: 1.29; }
.pi__step.is-current .pi__label { font-weight: 600; }
.pi__sub { display: block; margin-top: .125rem; font-size: .75rem; letter-spacing: .32px; color: var(--cds-text-secondary); }
.pi-compact { display: block; }
.pi-compact__segs { display: flex; gap: .25rem; }
.pi-compact__seg { flex: 1; height: 1.5rem; padding: 0; background: none; border: 0; border-top: .25rem solid var(--cds-border-subtle-01); transition: border-color var(--cds-duration-moderate-01); }
.pi-compact__seg.is-done { border-top-color: var(--cds-support-success); }
.pi-compact__seg.is-current { border-top-color: var(--cds-interactive); }
.pi-compact__label { display: flex; justify-content: space-between; gap: 1rem; color: var(--cds-text-secondary); }
.pi-compact__label b { color: var(--cds-text-primary); font-weight: 600; }
@media (min-width: 66rem) { .pi { display: block; } .pi-compact { display: none; } }

.step__head { margin-bottom: var(--cds-spacing-07); }
.step__head h2 { margin-top: .5rem; font-size: 2rem; line-height: 1.25; font-weight: 300; letter-spacing: 0; outline: none; }
.step__head p.lede { margin-top: .75rem; font-size: 1rem; line-height: 1.5; letter-spacing: 0; color: var(--cds-text-secondary); max-width: 36rem; }
.step.enter-fwd { animation: stepFwd var(--cds-duration-moderate-02) var(--ease-expressive-entrance) both; }
.step.enter-back { animation: stepBack var(--cds-duration-moderate-02) var(--ease-expressive-entrance) both; }
.reveal { animation: detailIn var(--cds-duration-moderate-02) var(--ease-expressive-entrance) both; }
.group-title { font-size: 1rem; line-height: 1.375; font-weight: 600; letter-spacing: 0; }
.group-title + .helper { margin-top: .25rem; margin-bottom: 1rem; }
.divider { height: 1px; background: var(--cds-border-subtle-00); border: 0; margin: 0; }

/* Title sweet-spot meter */
.meter { position: relative; height: .25rem; margin-top: .5rem; background: var(--cds-layer-accent-01); }
.meter__zone { position: absolute; top: 0; bottom: 0; left: 60%; width: 20%; background: color-mix(in srgb, var(--cds-support-success) 35%, transparent); }
.meter__fill { position: absolute; top: 0; bottom: 0; left: 0; width: 0; background: var(--cds-interactive); transition: width var(--cds-duration-moderate-01) var(--ease-standard), background-color var(--cds-duration-moderate-01); }
.meter.is-good .meter__fill { background: var(--cds-support-success); }
.meter.is-over .meter__fill { background: var(--cds-support-warning); }

/* Tag input */
.taginput { display: flex; flex-wrap: wrap; gap: .5rem; align-items: center; min-height: 2.5rem; padding: .375rem 1rem; background: var(--cds-field-01); border-bottom: 1px solid var(--cds-border-strong-01); outline: 2px solid transparent; outline-offset: -2px; cursor: text; }
.taginput:focus-within { outline-color: var(--cds-focus); }
.taginput input { flex: 1; min-width: 8rem; height: 1.75rem; background: none; border: 0; outline: 0; padding: 0; }
.taginput input::placeholder { color: var(--cds-text-placeholder); }
.taginput .tag { animation: pop var(--cds-duration-moderate-02) var(--ease-expressive-entrance) both; }

.actions { display: flex; align-items: stretch; justify-content: space-between; gap: 1rem; margin-top: var(--cds-spacing-09); padding-top: var(--cds-spacing-05); border-top: 1px solid var(--cds-border-subtle-00); }
.actions .btn-set { flex: 1; justify-content: flex-end; }
@media (max-width: 41.98rem) {
  .actions { position: sticky; bottom: 0; z-index: 5; margin-inline: -1rem; padding: 0; background: var(--cds-background); border-top: 1px solid var(--cds-border-subtle-01); }
  .actions > .btn--ghost { display: none; } .actions .btn-set .btn { max-width: none; min-width: 0; flex: 1 1 0; overflow: hidden; }
  .btn__long { display: none; } .btn__short { display: inline; }
}

/* Rail: yearbook preview + next reward */
.rail { display: grid; gap: var(--cds-spacing-05); }
.rail__label { display: flex; justify-content: space-between; align-items: center; margin-bottom: .5rem; }
.pv__page { background: var(--cds-layer-01); border-top: 3px solid var(--tone, var(--cds-border-subtle-01)); transition: border-color var(--cds-duration-moderate-02); }
.pv__img { aspect-ratio: 16 / 9; background: var(--cds-layer-02) center / cover no-repeat; display: grid; place-items: center; color: var(--cds-icon-secondary);
  background-image: linear-gradient(135deg, color-mix(in srgb, var(--tone, #6f6f6f) 28%, transparent), transparent 70%); }
.pv__body { padding: 1rem; display: grid; gap: .75rem; }
.pv__meta { display: flex; flex-wrap: wrap; gap: .5rem; align-items: center; font-size: .75rem; letter-spacing: .32px; color: var(--cds-text-secondary); }
.pv__title { font-size: 1.25rem; line-height: 1.3; font-weight: 400; letter-spacing: 0; overflow-wrap: anywhere; }
.pv__sum { color: var(--cds-text-secondary); overflow-wrap: anywhere; display: -webkit-box; -webkit-line-clamp: 5; -webkit-box-orient: vertical; overflow: hidden; }
.pv__quote { padding-left: .75rem; border-left: 2px solid var(--tone, var(--cds-border-strong-01)); font-family: var(--font-serif); font-style: italic; font-size: 1rem; line-height: 1.5; letter-spacing: 0; overflow-wrap: anywhere; }
.pv__quote footer { margin-top: .375rem; font-family: var(--font-sans); font-style: normal; font-size: .75rem; letter-spacing: .32px; color: var(--cds-text-secondary); }
.pv__foot { padding-top: .75rem; border-top: 1px solid var(--cds-border-subtle-01); font-size: .75rem; letter-spacing: .32px; color: var(--cds-text-secondary); }
.skel { display: block; height: .75rem; background: var(--cds-skeleton-element); opacity: .6; }
.skel--lg { height: 1.25rem; width: 80%; } .skel--w60 { width: 60%; } .skel + .skel { margin-top: .5rem; }

/* Review step */
.rv { border-top: 1px solid var(--cds-border-subtle-01); }
.rv__sec { border-bottom: 1px solid var(--cds-border-subtle-01); padding: 1rem 0 1.25rem; }
.rv__head { display: flex; align-items: center; gap: .75rem; margin-bottom: .75rem; }
.rv__head h3 { flex: 1; font-size: 1rem; font-weight: 600; letter-spacing: 0; }
.rv dl { display: grid; gap: .625rem 1.5rem; }
@media (min-width: 42rem) { .rv dl { grid-template-columns: 12rem minmax(0, 1fr); } }
.rv dt { font-size: .75rem; letter-spacing: .32px; color: var(--cds-text-secondary); padding-top: .125rem; }
.rv dd { overflow-wrap: anywhere; white-space: pre-line; }
.rv dd.is-missing { color: var(--cds-text-error); }
.rv dd.is-empty { color: var(--cds-text-helper); }
.rv__thumbs { display: flex; flex-wrap: wrap; gap: .25rem; }
.rv__thumbs img { width: 4rem; height: 3rem; object-fit: cover; }

/* 8. Box uploader ---------------------------------------------------------- */
.box { background: var(--cds-layer-01); }
.box__head { display: flex; flex-wrap: wrap; align-items: center; justify-content: space-between; gap: .5rem 1rem; padding: .75rem 1rem; border-bottom: 1px solid var(--cds-border-subtle-01); }
.box__conn { display: inline-flex; align-items: center; gap: .5rem; font-size: .75rem; letter-spacing: .32px; color: var(--cds-text-secondary); }
.dot { width: .5rem; height: .5rem; border-radius: 50%; background: var(--cds-support-success); box-shadow: 0 0 0 0 color-mix(in srgb, var(--cds-support-success) 60%, transparent); animation: ping 2.4s var(--ease-standard) infinite; }
.box__path { display: flex; flex-wrap: wrap; align-items: center; gap: .25rem .375rem; padding: .75rem 1rem; font-family: var(--font-mono); font-size: .75rem; line-height: 1.34; color: var(--cds-text-secondary); }
.box__path .icon { color: var(--accent-cyan); margin-right: .25rem; }
.box__path b { font-weight: 500; color: var(--cds-text-primary); }
.box__path i { font-style: normal; color: var(--cds-text-helper); }
.box__path span { transition: color var(--cds-duration-moderate-02); overflow-wrap: anywhere; }
.drop { position: relative; display: flex; flex-direction: column; align-items: flex-start; gap: .25rem; margin: 0 1rem; padding: 1.5rem 1rem; cursor: pointer; border: 1px dashed var(--cds-border-strong-01); color: var(--cds-text-secondary);
  transition: background-color var(--cds-duration-fast-02), border-color var(--cds-duration-fast-02); }
.drop:hover { background: var(--cds-layer-hover-01); }
.drop.is-over { background: var(--cds-highlight); border: 1px solid var(--cds-border-interactive); outline: 1px solid var(--cds-border-interactive); }
.drop:focus-within { outline: 2px solid var(--cds-focus); outline-offset: -2px; }
.drop input { position: absolute; opacity: 0; width: 1px; height: 1px; }
.drop__icon { color: var(--cds-link-primary); margin-bottom: .5rem; transition: transform var(--cds-duration-moderate-02) var(--ease-expressive); }
.drop:hover .drop__icon, .drop.is-over .drop__icon { transform: translateY(-4px); }
.drop__main { color: var(--cds-text-primary); font-size: 1rem; letter-spacing: 0; }
.drop__main u { color: var(--cds-link-primary); text-decoration: none; }
.drop.is-full { cursor: not-allowed; opacity: .5; }
.box__bar { display: flex; flex-wrap: wrap; align-items: center; justify-content: space-between; gap: .5rem 1rem; padding: .5rem 1rem; font-size: .75rem; letter-spacing: .32px; color: var(--cds-text-secondary); }
.files { display: grid; gap: 1px; background: var(--cds-border-subtle-01); border-top: 1px solid var(--cds-border-subtle-01); }
.files:empty { display: none; }
.file { display: grid; grid-template-columns: 4.5rem minmax(0, 1fr) auto; align-items: center; gap: 0 .75rem; min-height: 4rem; padding: .5rem .25rem .5rem .5rem; background: var(--cds-layer-01); animation: rowIn var(--cds-duration-moderate-02) var(--ease-expressive-entrance) both; }
.file__thumb { position: relative; width: 4.5rem; height: 3.375rem; padding: 0; border: 0; background: var(--cds-layer-02) center / cover no-repeat; color: var(--cds-icon-secondary); display: grid; place-items: center; overflow: hidden; }
.file__thumb img { width: 100%; height: 100%; object-fit: cover; transition: transform var(--cds-duration-moderate-02) var(--ease-expressive), opacity var(--cds-duration-moderate-02); }
.file__thumb:hover img { transform: scale(1.06); }
.file.is-uploading .file__thumb img { opacity: .45; }
.file__play { position: absolute; inset: auto .25rem .25rem auto; width: 1.25rem; height: 1.25rem; display: grid; place-items: center; background: rgba(0,0,0,.7); color: #fff; }
.file__name { overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }
.file__meta { display: flex; flex-wrap: wrap; align-items: center; gap: .125rem .5rem; margin-top: .125rem; font-size: .75rem; letter-spacing: .32px; color: var(--cds-text-secondary); }
.file__state { display: inline-flex; align-items: center; gap: .25rem; font-variant-numeric: tabular-nums; }
.file.is-done .file__state { color: var(--cds-support-success); }
.file.is-error .file__state { color: var(--cds-text-error); }
.file .pbar { margin-top: .375rem; }
.file.is-done .pbar { display: none; }
.file.is-done .file__state .st { animation: pop var(--cds-duration-slow-01) var(--ease-expressive-entrance) both; }
.file__actions { display: flex; }

/* 9. Confirmation ---------------------------------------------------------- */
.done { padding-top: var(--cds-spacing-10); row-gap: var(--cds-spacing-07); }
.done__main { grid-column: 1 / -1; }
.done__side { grid-column: 1 / -1; display: grid; gap: var(--cds-spacing-05); align-content: start; }
@media (min-width: 66rem) { .done__main { grid-column: 1 / span 9; } .done__side { grid-column: 11 / -1; } }
.done__check { width: 4.5rem; height: 4.5rem; color: var(--cds-support-success); }
.done__check circle { stroke-dasharray: 204; stroke-dashoffset: 204; animation: draw 600ms 150ms var(--ease-expressive) forwards; }
.done__check path { stroke-dasharray: 40; stroke-dashoffset: 40; animation: draw 360ms 650ms var(--ease-expressive) forwards; }
.done__title { outline: none; margin-top: var(--cds-spacing-06); font-size: clamp(2rem, 1.4rem + 2.6vw, 3.375rem); line-height: 1.19; font-weight: 300; letter-spacing: 0; }
.done__lede { margin-top: var(--cds-spacing-05); max-width: 40rem; font-size: 1rem; line-height: 1.5; letter-spacing: 0; color: var(--cds-text-secondary); }
.done__stats { display: grid; grid-template-columns: repeat(auto-fit, minmax(9rem, 1fr)); gap: .25rem; margin-top: var(--cds-spacing-08); }
.stat { background: var(--cds-layer-01); padding: 1rem; border-top: 2px solid var(--tone, var(--cds-interactive)); }
.stat b { display: block; font-size: 2.25rem; line-height: 1.2; font-weight: 300; letter-spacing: 0; font-variant-numeric: tabular-nums; }
.stat > span { font-size: .75rem; letter-spacing: .32px; color: var(--cds-text-secondary); }
.next { border-left: 1px solid var(--cds-border-subtle-01); }
.next li { position: relative; padding: 0 0 1.25rem 1.25rem; }
.next li::before { content: ""; position: absolute; left: -4px; top: .375rem; width: 7px; height: 7px; border-radius: 50%; background: var(--tone, var(--cds-interactive)); }
.next li:last-child { padding-bottom: 0; }
.next b { display: block; font-weight: 600; }
.next span { font-size: .75rem; letter-spacing: .32px; color: var(--cds-text-secondary); }

/* 10. Prototype bar + motion ------------------------------------------------ */
.proto { display: flex; flex-wrap: wrap; align-items: center; gap: .5rem 1rem; padding: .625rem 1rem; border-top: 1px solid var(--cds-border-subtle-00); font-size: .75rem; letter-spacing: .32px; color: var(--cds-text-secondary); background: var(--cds-background); }
.proto select { height: 2rem; padding: 0 2rem 0 .5rem; background: var(--cds-field-01); border: 0; border-bottom: 1px solid var(--cds-border-strong-01); color: var(--cds-text-primary); }
.proto__note { margin-left: auto; color: var(--cds-text-helper); }
.confetti { position: fixed; inset: 0; width: 100%; height: 100%; z-index: 950; pointer-events: none; display: none; }

@keyframes viewIn { from { opacity: 0; transform: translateY(12px); } }
@keyframes stepFwd { from { opacity: 0; transform: translateX(24px); } }
@keyframes stepBack { from { opacity: 0; transform: translateX(-24px); } }
@keyframes detailIn { from { opacity: 0; transform: translateY(-6px); } }
@keyframes rowIn { from { opacity: 0; transform: translateY(8px); } }
@keyframes fade { from { opacity: 0; } }
@keyframes rise { from { opacity: 0; transform: translateY(24px); } }
@keyframes slideR { from { transform: translateX(-100%); } }
@keyframes toastIn { from { opacity: 0; transform: translateX(110%); } }
@keyframes toastOut { to { opacity: 0; transform: translateX(110%); } }
@keyframes pop { 0% { transform: scale(.4); opacity: 0; } 70% { transform: scale(1.12); opacity: 1; } 100% { transform: scale(1); } }
@keyframes bump { 40% { transform: scale(1.12); } }
@keyframes floatUp { from { opacity: 0; transform: translate(-50%, 0); } 25% { opacity: 1; } to { opacity: 0; transform: translate(-50%, 1.25rem); } }
@keyframes spin { to { transform: rotate(360deg); } }
@keyframes growX { from { transform: scaleX(0); } }
@keyframes pulse { 0% { box-shadow: 0 0 0 0 color-mix(in srgb, var(--tone, #4589ff) 55%, transparent); } 70%, 100% { box-shadow: 0 0 0 8px transparent; } }
@keyframes ping { 0% { box-shadow: 0 0 0 0 color-mix(in srgb, var(--cds-support-success) 60%, transparent); } 60%, 100% { box-shadow: 0 0 0 6px transparent; } }
@keyframes draw { to { stroke-dashoffset: 0; } }

@media (prefers-reduced-motion: reduce) {
  *, *::before, *::after { animation-duration: 1ms !important; animation-iteration-count: 1 !important; transition-duration: 1ms !important; scroll-behavior: auto !important; }
}

/* 11. IBM Design Language layer: pictograms + line-style illustration -------- */

/* Pictograms: productive = currentColor, expressive = gradient fill (set per instance). */
.picto { flex: none; display: block; overflow: visible; }
.picto.is-fallback { opacity: .7; }
.tile__picto { color: var(--cds-icon-secondary); }

/* Hero art */
.hero__art { grid-column: 1 / -1; margin: 0; max-width: 26rem; justify-self: start; width: 100%; }
.hero__art figcaption { margin-top: .5rem; max-width: 22rem; color: var(--cds-text-helper); }
@media (min-width: 66rem) { .hero__copy { grid-column: 1 / span 8; } .hero__art { grid-column: 9 / -1; max-width: 37rem; justify-self: end; align-self: center; } .hero .grid { align-items: center; } }
@media (max-width: 41.98rem) { .hero__art { max-width: 20rem; } }

.ill { width: 100%; height: auto; overflow: visible; fill: none; stroke-linecap: square; }
.ill__orbit { stroke: var(--cds-border-subtle-01); stroke-width: 1; stroke-dasharray: 1 7; stroke-linecap: round; transform-origin: 280px 220px; animation: orbit 120s linear infinite; }
.ill__ring { stroke: var(--cds-border-subtle-00); stroke-width: 1; }
.ill__link { stroke: var(--cds-border-subtle-01); stroke-width: 1; }
.ill__link.is-on { stroke: url(#ill-grad); stroke-width: 2; stroke-dasharray: 4 4; animation: flow 1.2s linear infinite; }
.ill__port { fill: var(--cds-background); stroke: var(--cds-border-strong-01); stroke-width: 1; }
.ill__port.is-on { fill: var(--g-purple-a); stroke: none; }
.ill__stack { stroke: var(--cds-border-subtle-01); stroke-width: 1; }
.ill__page { stroke: var(--cds-text-secondary); stroke-width: 2; stroke-linejoin: round; fill: var(--cds-layer-01); }
.ill__part { stroke: var(--cds-border-strong-01); stroke-width: 1; stroke-dasharray: 2 3; opacity: .7; transition: opacity var(--cds-duration-slow-01); }
.ill__part.is-on { stroke: url(#ill-grad); stroke-width: 2; stroke-dasharray: none; opacity: 1; animation: partIn var(--cds-duration-slow-02) var(--ease-expressive-entrance) both; }
.ill__node { cursor: pointer; outline: none; animation: float 7s ease-in-out infinite; animation-delay: var(--d); color: var(--cds-icon-secondary); }
.ill__node > circle { fill: var(--cds-background); stroke: var(--cds-border-strong-01); stroke-width: 1; transition: fill var(--cds-duration-fast-02), stroke-width var(--cds-duration-fast-02); }
.ill__node.is-on > circle { stroke: url(#ill-grad); stroke-width: 2; }
.ill__node:hover > circle { fill: var(--cds-layer-hover-01); stroke-width: 2; }
.ill__node:hover { color: var(--cds-icon-primary); }
.ill__node:focus-visible > circle { stroke: var(--cds-focus); stroke-width: 2; }
.ill__node .picto { stroke: none; }
.ill__tick circle { fill: var(--cds-support-success); stroke: var(--cds-background); stroke-width: 2; }
.ill__tick path { stroke: var(--cds-background); stroke-width: 2; }

/* Submission window band: one bar per day of the window */
.wband { grid-column: 1 / -1; position: relative; display: grid; gap: var(--cds-spacing-06); padding: var(--cds-spacing-06); background: var(--cds-layer-01); }
.wband::before { content: ""; position: absolute; inset: 0 0 auto 0; height: 2px; background: var(--grad-accent); }
.wband__num { display: flex; align-items: baseline; gap: .75rem; margin-top: var(--cds-spacing-03); white-space: nowrap; }
.wband__num b { font-size: 4.25rem; line-height: 1; font-weight: 300; letter-spacing: -.5px; font-variant-numeric: tabular-nums; }
.wband__num b.is-text { font-size: 3rem; }
.wband__num span { font-size: 1rem; letter-spacing: 0; color: var(--cds-text-secondary); }
@media (min-width: 42rem) { .wband { grid-template-columns: auto minmax(0, 1fr); align-items: center; column-gap: var(--cds-spacing-09); } .wband__next { grid-column: 1 / -1; padding-top: var(--cds-spacing-05); border-top: 1px solid var(--cds-border-subtle-01); } }
@media (min-width: 66rem) { .wband { grid-template-columns: auto minmax(0, 1fr) 17rem; padding: var(--cds-spacing-06) var(--cds-spacing-07); } .wband__next { grid-column: auto; padding: 0 0 0 var(--cds-spacing-07); border-top: 0; border-left: 1px solid var(--cds-border-subtle-01); align-self: stretch; } }

/* Timeline detail pictogram */
.tl__picto { margin-bottom: .75rem; }

/* Achievement cards */

/* Closing band */
.closing { grid-column: 1 / -1; display: grid; gap: var(--cds-spacing-06); align-items: center; padding: var(--cds-spacing-07) var(--cds-spacing-06); border: 1px solid var(--cds-border-subtle-00); background: var(--hero-glow); }
.closing__art { display: flex; align-items: flex-end; gap: 1rem; color: var(--cds-icon-secondary); }
.closing h2 { font-size: 1.75rem; line-height: 1.29; font-weight: 300; letter-spacing: 0; }
.closing p { margin-top: .25rem; color: var(--cds-text-secondary); }
@media (min-width: 66rem) { .closing { grid-template-columns: auto minmax(0, 1fr) auto; column-gap: var(--cds-spacing-09); padding: var(--cds-spacing-07) var(--cds-spacing-08); } }

/* Step header + theme tiles + dropzone + confirmation art */
.step__head { display: flex; justify-content: space-between; align-items: flex-start; gap: var(--cds-spacing-06); }
.step__picto { display: none; animation: pictoIn var(--cds-duration-slow-01) var(--ease-expressive-entrance) both; }
@media (min-width: 42rem) { .step__picto { display: block; } }
.ttile { min-height: 9.5rem; }
.ttile__picto { display: block; margin-bottom: .75rem; color: var(--cds-icon-secondary); transition: transform var(--cds-duration-moderate-02) var(--ease-expressive); }
.ttile:hover .ttile__picto, .ttile.is-selected .ttile__picto { transform: translateY(-2px); color: var(--tone); }
.ttile__bar { display: none; }
.drop { align-items: center; text-align: center; padding: 2rem 1rem; }
.drop__icon { margin-bottom: .75rem; }
.done__art { margin: 0 auto; max-width: 20rem; width: 100%; }

@keyframes float { 50% { transform: translateY(-4px); } }
@keyframes orbit { to { transform: rotate(360deg); } }
@keyframes flow { to { stroke-dashoffset: -8; } }
@keyframes partIn { from { opacity: 0; transform: translateY(4px); } }
@keyframes barIn { from { transform: scaleY(0); } }
@keyframes pictoIn { from { opacity: 0; transform: translateY(8px) scale(.94); } }

/* Step slide-in must not create a transient horizontal scrollbar */
.flow__main { overflow-x: clip; }

/* 12. Hero motion piece ------------------------------------------------------
   A stacked "2026" with six story cards in a tilted 3D orbit. Everything inside
   .fx is sized in cqw so the piece scales with its column. Positions, depth
   order and blur are set per frame by initHeroFx() in app.js.               */
.hero__dots { position: absolute; inset: 0; z-index: -1; width: 100%; height: 100%; pointer-events: none; }
.hero__art { max-width: 28rem; }
.hero__art figcaption { margin-top: 1rem; }

.fx { position: relative; width: 100%; aspect-ratio: 1; container-type: inline-size; --px: 0; --py: 0; }

.fx__year { position: absolute; inset: 0; z-index: 3; display: grid; place-content: center; justify-items: center; gap: 2.6cqw; pointer-events: none; animation: fxYearIn 1.2s var(--ease-expressive-entrance) both; }
.fx__kicker { font-family: var(--font-mono); font-size: max(9px, 2cqw); letter-spacing: .3em; text-transform: uppercase; color: var(--cds-text-secondary); padding-left: .3em; }
.fx__digits { position: relative; font-size: 39cqw; font-weight: 600; line-height: .8; letter-spacing: -.045em; text-align: center; font-variant-numeric: lining-nums;
  transform: translate(calc(var(--px) * -1.4cqw), calc(var(--py) * -1.4cqw)); }
.fx__digits > span { display: block; }
.fx__solid { position: relative; padding-bottom: .04em; color: transparent; -webkit-background-clip: text; background-clip: text;
  background-image: linear-gradient(115deg, var(--g-blue-a) 0%, var(--g-purple-a) 38%, var(--g-magenta-a) 68%, #ffb784 100%); background-size: 220% 220%; animation: fxShimmer 9s ease-in-out infinite alternate; }

.fx__card { position: absolute; left: 50%; top: 50%; z-index: 2; width: 21.6cqw; height: 27cqw; margin: -13.5cqw 0 0 -10.8cqw; padding: 0; border: 0; background: none; opacity: 0; will-change: transform, opacity; -webkit-tap-highlight-color: transparent; }
.fx__card:hover, .fx__card:focus-visible { z-index: 40 !important; opacity: 1 !important; filter: none !important; outline: none; }
.fxc { position: absolute; inset: 0; display: flex; flex-direction: column; padding: 2.2cqw; border-radius: 1.4cqw; overflow: hidden; text-align: left; font-size: 1.8cqw; line-height: 1.3; letter-spacing: 0; color: #fff;
  box-shadow: 0 2.6cqw 6cqw rgba(0,0,0,.5), inset 0 0 0 1px rgba(255,255,255,.14); transition: transform var(--cds-duration-moderate-02) var(--ease-expressive), box-shadow var(--cds-duration-moderate-02); }
:root[data-carbon-theme="white"] .fxc { box-shadow: 0 2.2cqw 5cqw rgba(22,22,22,.28), inset 0 0 0 1px rgba(22,22,22,.08); }
.fxc::after { content: ""; position: absolute; inset: 0; pointer-events: none; background: linear-gradient(118deg, rgba(255,255,255,.22), transparent 36%); }
.fx__card:hover .fxc, .fx__card:focus-visible .fxc { transform: translateY(-1.4cqw) scale(1.1); box-shadow: 0 4cqw 9cqw rgba(0,0,0,.6), 0 0 0 .45cqw var(--cds-focus); }
.fxc b { display: -webkit-box; -webkit-box-orient: vertical; -webkit-line-clamp: 4; overflow: hidden; font-weight: 600; font-size: 2.05cqw; line-height: 1.22; overflow-wrap: anywhere; }
.fxc i { font-style: normal; font-size: 1.6cqw; opacity: .82; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; max-width: 100%; }
.fxc__check { position: absolute; top: -1.8cqw; right: -1.8cqw; width: 5.2cqw; height: 5.2cqw; display: grid; place-items: center; border-radius: 50%; background: #42be65; color: #071908; box-shadow: 0 0 0 .5cqw var(--cds-background), 0 0 4cqw rgba(66,190,101,.7); }
.fxc__check .icon { width: 3cqw; height: 3cqw; stroke-width: 4; }
.fxc__tip { position: absolute; left: 50%; top: calc(100% + 2cqw); transform: translateX(-50%) translateY(-4px); padding: .35em .8em; white-space: nowrap; font-family: var(--font-mono); font-size: max(11px, 1.8cqw); letter-spacing: .04em;
  background: var(--cds-background-inverse); color: var(--cds-text-inverse); opacity: 0; pointer-events: none; transition: opacity var(--cds-duration-moderate-01), transform var(--cds-duration-moderate-01) var(--ease-standard); }
.fx__card:hover .fxc__tip, .fx__card:focus-visible .fxc__tip { opacity: 1; transform: translateX(-50%); }

/* card faces */
.fxc--assets { padding: 1.6cqw 1.6cqw 0; background: #fff; color: #161616; }
.fxc__photo { position: relative; flex: 1; overflow: hidden; background: linear-gradient(#2a1470 0%, #8a3ffc 36%, #ff7eb6 66%, #ffb784 100%) center / cover no-repeat; }
.fxc__sun { position: absolute; left: 56%; top: 30%; width: 6.4cqw; height: 6.4cqw; border-radius: 50%; background: #fff3d6; box-shadow: 0 0 5cqw 1cqw rgba(255,217,160,.8); animation: fxSun 7s ease-in-out infinite alternate; }
.fxc__hill { position: absolute; inset: auto 0 0 0; height: 48%; background: #31135e; clip-path: polygon(0 100%, 0 62%, 22% 30%, 40% 58%, 62% 12%, 82% 48%, 100% 28%, 100% 100%); }
.fxc__hill--2 { height: 30%; background: #190b2e; clip-path: polygon(0 100%, 0 40%, 30% 70%, 55% 30%, 78% 66%, 100% 44%, 100% 100%); }
.fxc__cap { display: flex; align-items: center; height: 5.2cqw; font-family: var(--font-mono); font-size: 1.55cqw; letter-spacing: .1em; text-transform: uppercase; color: #525252; }

.fxc--story { gap: 1.4cqw; background: #f4f4f4; color: #161616; }
.fxc__tag { align-self: flex-start; max-width: 100%; padding: .25em .8em; border-radius: 2cqw; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; background: #0f62fe; color: #fff; font-size: 1.45cqw; }
.fxc__lines { display: grid; gap: 1.1cqw; margin-top: auto; }
.fxc__lines i { display: block; height: .7cqw; max-width: none; background: #c6c6c6; opacity: 1; }
.fxc__lines i:last-child { width: 58%; }

.fxc--people { gap: .8cqw; background: linear-gradient(150deg, #8a3ffc, #d02670); }
.fxc__q { height: 5.6cqw; font-family: var(--font-serif); font-size: 13cqw; line-height: .78; opacity: .92; }
.fxc--people b { font-family: var(--font-serif); font-style: italic; font-weight: 400; }
.fxc--people i { margin-top: auto; }

.fxc--details { align-items: center; gap: 1cqw; padding-top: 4.6cqw; text-align: center; background: linear-gradient(165deg, #0f62fe, #001d6c); }
.fxc__hole { position: absolute; top: 1.6cqw; left: 50%; width: 5cqw; height: 1.1cqw; margin-left: -2.5cqw; border-radius: 1cqw; background: rgba(0,0,0,.5); }
.fxc__avatar { flex: none; display: grid; place-items: center; width: 8.4cqw; height: 8.4cqw; border-radius: 50%; background: rgba(255,255,255,.16); box-shadow: inset 0 0 0 1px rgba(255,255,255,.45); font-size: 3.6cqw; font-weight: 300; }
.fxc__avatar .picto { width: 5.6cqw; height: 5.6cqw; }
.fxc--details b { -webkit-line-clamp: 2; }
.fxc__code { width: 100%; height: 2.2cqw; margin-top: auto; opacity: .55; background: repeating-linear-gradient(90deg, #fff 0 .4cqw, transparent .4cqw .9cqw, #fff .9cqw 1.1cqw, transparent 1.1cqw 1.9cqw); }

.fxc--impact { gap: 1cqw; background: linear-gradient(165deg, #005d5d, #061f21); }
.fxc__k { font-family: var(--font-mono); font-size: 1.5cqw; letter-spacing: .16em; text-transform: uppercase; color: #9ef0f0; }
.fxc--impact b { -webkit-line-clamp: 3; }
.fxc__bars { display: flex; align-items: flex-end; gap: 1cqw; height: 7.6cqw; margin-top: auto; }
.fxc__bars i { flex: 1; max-width: none; opacity: 1; background: linear-gradient(#9ef0f0, #08bdba); transform-origin: bottom; animation: fxBar 2.6s ease-in-out infinite alternate; }
.fxc__bars i:nth-child(1) { height: 32%; } .fxc__bars i:nth-child(2) { height: 48%; animation-delay: -.5s; } .fxc__bars i:nth-child(3) { height: 42%; animation-delay: -1s; }
.fxc__bars i:nth-child(4) { height: 72%; animation-delay: -1.5s; } .fxc__bars i:nth-child(5) { height: 100%; animation-delay: -2s; }

.fxc--approval { align-items: center; justify-content: center; gap: 1.4cqw; text-align: center; background: linear-gradient(165deg, #2c2c2c, #101010); }
.fxc__seal { width: 15.5cqw; height: 15.5cqw; overflow: visible; color: #f1c21b; fill: none; stroke: currentColor; stroke-width: 1.5; }
.is-done .fxc__seal { color: #42be65; }
.fxc__seal text { fill: currentColor; stroke: none; font: 600 8.6px var(--font-mono); }
.fxc__spin { transform-origin: 50px 50px; animation: fxSpin 22s linear infinite; }
.fxc__tick { stroke-width: 5; } .fxc__wait { stroke-width: 5; stroke-linecap: round; }

@media (min-width: 66rem) { .hero__art { max-width: 37rem; } }
@media (max-width: 41.98rem) { .hero__art { max-width: none; } }

@keyframes fxShimmer { from { background-position: 0% 30%; } to { background-position: 100% 70%; } }
@keyframes fxYearIn { from { opacity: 0; transform: translateY(6cqw) scale(.92); filter: blur(10px); } }
@keyframes fxBar { from { transform: scaleY(.55); } to { transform: scaleY(1); } }
@keyframes fxSpin { to { transform: rotate(360deg); } }
@keyframes fxSun { to { transform: translateY(2.4cqw); } }

/* 13. Hero background: drifting colour field -----------------------------------
   Four soft blobs on their own slow paths (transform only, so it stays on the
   compositor). They sit under the dot field, so the dots pick up the colour
   passing behind them.                                                       */
:root, :root[data-carbon-theme="g100"] { --glow-a: rgba(15,98,254,.5); --glow-b: rgba(138,63,252,.4); --glow-c: rgba(255,126,182,.24); --glow-d: rgba(8,189,186,.2); }
:root[data-carbon-theme="white"] { --glow-a: rgba(15,98,254,.2); --glow-b: rgba(138,63,252,.16); --glow-c: rgba(238,83,150,.14); --glow-d: rgba(0,157,154,.12); }
.hero__glow { position: absolute; inset: 0; z-index: -1; overflow: hidden; pointer-events: none; }
.hero__glow i { position: absolute; display: block; aspect-ratio: 1; border-radius: 50%; will-change: transform; }
.hero__glow i:nth-child(1) { width: 62%; min-width: 30rem; right: -12%; top: -34%; background: radial-gradient(closest-side, var(--glow-a), transparent); animation: glowA 19s ease-in-out infinite; }
.hero__glow i:nth-child(2) { width: 48%; min-width: 24rem; right: -16%; top: 22%; background: radial-gradient(closest-side, var(--glow-b), transparent); animation: glowB 24s ease-in-out infinite; }
.hero__glow i:nth-child(3) { width: 40%; min-width: 20rem; left: 30%; top: 34%; background: radial-gradient(closest-side, var(--glow-c), transparent); animation: glowC 29s ease-in-out infinite; }
.hero__glow i:nth-child(4) { width: 34%; min-width: 18rem; left: -8%; top: -22%; background: radial-gradient(closest-side, var(--glow-d), transparent); animation: glowD 34s ease-in-out infinite; }
@keyframes glowA { 0%, 100% { transform: translate3d(0, 0, 0) scale(1); } 30% { transform: translate3d(-26%, 16%, 0) scale(1.2); } 62% { transform: translate3d(-8%, 38%, 0) scale(.86); } 82% { transform: translate3d(10%, 12%, 0) scale(1.08); } }
@keyframes glowB { 0%, 100% { transform: translate3d(0, 0, 0) scale(1); } 28% { transform: translate3d(-34%, -22%, 0) scale(1.24); } 58% { transform: translate3d(-58%, 14%, 0) scale(.9); } 80% { transform: translate3d(-18%, 26%, 0) scale(1.12); } }
@keyframes glowC { 0%, 100% { transform: translate3d(0, 0, 0) scale(1); } 34% { transform: translate3d(36%, -30%, 0) scale(1.3); } 66% { transform: translate3d(-30%, -12%, 0) scale(.84); } }
@keyframes glowD { 0%, 100% { transform: translate3d(0, 0, 0) scale(1); } 40% { transform: translate3d(48%, 34%, 0) scale(1.36); } 72% { transform: translate3d(18%, 70%, 0) scale(.9); } }

/* 14. Glass card: the submission window sits on the moving colour field ---------
   Translucent fill + backdrop blur so the gradient and dots read through it.   */
:root, :root[data-carbon-theme="g100"] { --glass-bg: rgba(38,38,38,.42); --glass-edge: rgba(255,255,255,.14); --glass-shine: rgba(255,255,255,.1); --glass-shadow: 0 1.5rem 3rem rgba(0,0,0,.35); --glass-cell: rgba(255,255,255,.2); }
:root[data-carbon-theme="white"] { --glass-bg: rgba(255,255,255,.5); --glass-edge: rgba(22,22,22,.1); --glass-shine: rgba(255,255,255,.9); --glass-shadow: 0 1.5rem 3rem rgba(22,22,22,.1); --glass-cell: rgba(22,22,22,.2); }
.wband { background: var(--glass-bg); border: 1px solid var(--glass-edge); border-radius: 1.25rem; overflow: hidden;
  -webkit-backdrop-filter: blur(22px) saturate(150%); backdrop-filter: blur(22px) saturate(150%);
  box-shadow: inset 0 1px 0 var(--glass-shine), var(--glass-shadow); }
.wband::before { height: 1px; opacity: .9; }
@supports not ((backdrop-filter: blur(1px)) or (-webkit-backdrop-filter: blur(1px))) { .wband { background: var(--cds-layer-01); } }
/* Two more blobs travel along the bottom of the hero so the glass card always has colour behind it. */
.hero__glow i:nth-child(5) { width: 44%; min-width: 22rem; left: -6%; bottom: -16rem; background: radial-gradient(closest-side, var(--glow-a), transparent); animation: glowE 21s ease-in-out infinite; }
.hero__glow i:nth-child(6) { width: 38%; min-width: 20rem; right: -4%; bottom: -13rem; background: radial-gradient(closest-side, var(--glow-c), transparent 90%), radial-gradient(closest-side, var(--glow-b), transparent); animation: glowF 27s ease-in-out infinite; }
@keyframes glowE { 0%, 100% { transform: translate3d(0, 0, 0) scale(1); } 35% { transform: translate3d(70%, -10%, 0) scale(1.2); } 70% { transform: translate3d(130%, 6%, 0) scale(.9); } }
@keyframes glowF { 0%, 100% { transform: translate3d(0, 0, 0) scale(1); } 40% { transform: translate3d(-80%, -14%, 0) scale(1.25); } 75% { transform: translate3d(-150%, 4%, 0) scale(.92); } }

/* 15. Flowing light ribbons (WebGL canvas). When it is running, the CSS blobs step aside. */
.hero__flow { position: absolute; inset: 0; z-index: -1; width: 100%; height: 100%; pointer-events: none; animation: fade 1.4s var(--ease-entrance) both; }
.hero.has-flow .hero__glow { display: none; }

/* 16. Glass panel, heavier: the backdrop is blurred until shapes dissolve into a
   colour wash (no dots or edges read through), under a faint dark tint.        */
:root, :root[data-carbon-theme="g100"] { --glass-fill: linear-gradient(180deg, rgba(52,52,66,.34), rgba(20,20,28,.46)); --glass-edge: rgba(255,255,255,.13); --glass-shine: rgba(255,255,255,.14); --glass-well: rgba(8,8,14,.34); }
:root[data-carbon-theme="white"] { --glass-fill: linear-gradient(180deg, rgba(255,255,255,.62), rgba(255,255,255,.4)); --glass-edge: rgba(255,255,255,.9); --glass-shine: rgba(255,255,255,1); --glass-well: rgba(22,22,22,.07); }
.wband { background: var(--glass-fill); border-radius: 1.75rem; border-color: var(--glass-edge);
  -webkit-backdrop-filter: blur(56px) saturate(165%); backdrop-filter: blur(56px) saturate(165%);
  box-shadow: inset 0 1px 0 var(--glass-shine), inset 0 0 2.5rem rgba(255,255,255,.03), var(--glass-shadow); }
.wband::before { display: none; }
@media (min-width: 42rem) { .wband { padding: var(--cds-spacing-07); } }
/* day cells become recessed wells, like the controls inside Stitch's panel */
/* Panel tint: dim the blurred backdrop so text on the glass keeps its contrast. */
:root, :root[data-carbon-theme="g100"] { --glass-fill: linear-gradient(180deg, rgba(44,44,60,.34), rgba(14,14,22,.5)); --glass-dim: brightness(.7); }
:root[data-carbon-theme="white"] { --glass-dim: brightness(1.06); }
.wband { -webkit-backdrop-filter: blur(56px) saturate(170%) var(--glass-dim); backdrop-filter: blur(56px) saturate(170%) var(--glass-dim); }
.wband .eyebrow, .wband__legend, .wband .day, .wband .day b, .wband__num span, .wband__next span { color: color-mix(in srgb, var(--cds-text-primary) 78%, transparent); }
.hero__art figcaption { color: var(--cds-text-secondary); }
/* Panel blur strength: one knob. Raised so ribbon edges no longer read through the glass. */
:root { --glass-blur: 120px; }
.wband { -webkit-backdrop-filter: blur(var(--glass-blur)) saturate(170%) var(--glass-dim); backdrop-filter: blur(var(--glass-blur)) saturate(170%) var(--glass-dim); }
/* With the blur actually compositing, let a little more of the colour wash through. */
:root, :root[data-carbon-theme="g100"] { --glass-dim: brightness(.84); }
/* Blur pulled back so the ribbon's movement still reads through the glass. */
:root { --glass-blur: 36px; }
:root, :root[data-carbon-theme="g100"] { --glass-dim: brightness(.92); --glass-fill: linear-gradient(180deg, rgba(44,44,60,.28), rgba(14,14,22,.42)); }

/* 17. Timeline: the milestone track is gone; a compact stepper browses the detail panel. */
.tl__step { display: flex; align-items: center; gap: .25rem; color: var(--cds-text-secondary); }
.tl__step .mono { min-width: 4.5rem; text-align: center; font-size: .75rem; letter-spacing: .08em; }
.tl__detail { margin-top: 0; }


/* 18. Shared by the submission window line. */
@keyframes railIn { from { transform: scaleX(0); } }


/* 19. Submission window, simplified: the count, and one line for the window. */
@media (min-width: 42rem) { .wband { grid-template-columns: auto minmax(0, 1fr); column-gap: var(--cds-spacing-10); } }
.wline { display: grid; gap: .875rem; min-width: 0; }
.wline__head, .wline__ends { display: flex; justify-content: space-between; align-items: baseline; gap: 1rem; }
.wline__head strong { font-size: 1rem; font-weight: 600; letter-spacing: 0; }
.wline__head span, .wline__ends { font-family: var(--font-mono); font-size: .75rem; letter-spacing: .04em; color: color-mix(in srgb, var(--cds-text-primary) 72%, transparent); }
.wline__rail { position: relative; height: .25rem; border-radius: .25rem; background: var(--glass-cell); }
.wline__rail i { position: absolute; inset: 0 auto 0 0; width: max(.25rem, calc(var(--p) * 100%)); border-radius: inherit; background: var(--grad-accent); box-shadow: 0 0 .875rem color-mix(in srgb, var(--g-purple-a) 80%, transparent);
  transform-origin: left; animation: railIn 1s var(--ease-expressive) both; }
.wline__rail b { position: absolute; top: 50%; left: calc(var(--p) * 100%); width: .875rem; height: .875rem; margin: -.4375rem 0 0 -.4375rem; border-radius: 50%; background: #fff;
  box-shadow: 0 0 0 .25rem color-mix(in srgb, var(--g-purple-a) 36%, transparent), 0 0 1.25rem .25rem color-mix(in srgb, var(--g-magenta-a) 70%, transparent); animation: pop var(--cds-duration-slow-01) .7s var(--ease-expressive-entrance) both; }
:root[data-carbon-theme="white"] .wline__rail b { background: var(--cds-interactive); }


/* 20. Hero piece, refined: no outline echoes or halo behind the numerals. They
   now carry their own soft shadow so the cards behind still read as behind.    */
.fx__solid { filter: drop-shadow(0 1.2cqw 2.6cqw rgba(8,8,24,.55)); }
:root[data-carbon-theme="white"] .fx__solid { filter: drop-shadow(0 1.2cqw 2.4cqw rgba(22,22,60,.22)); }
.fx__digits { font-size: 40cqw; }
.fx__card { width: 20.4cqw; height: 25.5cqw; margin: -12.75cqw 0 0 -10.2cqw; }
.fxc { border-radius: 1.6cqw; }
.fxc b { font-size: 1.95cqw; }
.fxc__avatar { width: 7.8cqw; height: 7.8cqw; }
.fxc__seal { width: 14.4cqw; height: 14.4cqw; }
.fxc__q { font-size: 12cqw; height: 5cqw; }
.hero__art figcaption b { font-weight: 600; color: var(--cds-text-primary); }

/* 21. Flow action buttons: size to their label instead of splitting the row in
   half, so the arrow is never pushed out of the Next button. When the form
   column is too narrow for the full label, fall back to the short one.        */
.actions { container-type: inline-size; }
.btn-set .btn { flex: 0 0 auto; max-width: none; min-width: 7rem; }
.btn-set .btn--primary { min-width: 11rem; }
@container (max-width: 30rem) {
  .btn__long { display: none; } .btn__short { display: inline; }
  .btn-set .btn--primary { min-width: 8rem; }
}


/* 22. Stories by sector: informational, not a ranking. One calm bar colour,
   no rank column, no winner treatment.                                         */
.board__row { grid-template-columns: minmax(0, 1fr) auto; padding: .875rem .75rem; }
.board__bar { grid-column: 1 / -1; }
.board__row:nth-child(1) .board__bar i:first-child { background: var(--cds-interactive); }
.board__bar i { background: color-mix(in srgb, var(--cds-interactive) 78%, transparent); }
.tile__picto { color: var(--cds-icon-secondary); }



/* 24. Glass panel: square corners. */
.wband { border-radius: 0; }

/* 25. Optical alignment: at display size the E and P of the headline carry about
   0.1em of built-in left space, so the ink sat ~5px right of the eyebrow above.
   Pull the headline back by that amount (scales with the fluid font size).     */
.hero__title { margin-left: calc(-.0988em + 1px); }

/* 26. Caption sits centred under the hero piece instead of hugging its left edge. */
.hero__art figcaption { max-width: none; text-align: center; }


/* 27. Card spacing: one gap everywhere on the overview, kept tight.
   Cards that follow one another sit --card-gap apart, across and down.
   Sections that open with a heading get a little more air above the heading. */
:root { --card-gap: .5rem; }
.sec { padding-top: var(--cds-spacing-07); }
.sec--tight { padding-top: var(--card-gap); }
.sec-head { margin-bottom: var(--cds-spacing-05); }
.ov-row { column-gap: var(--card-gap); row-gap: var(--card-gap); }
.stories { display: grid; gap: var(--card-gap); background: none; }
.stories__row { background: var(--cds-layer-01); border-bottom: 0; }
.view { padding-bottom: var(--cds-spacing-07); }


/* 28. Pictogram hover: a small spring (lift, lean, settle) with a light sweep
   passing across the drawing, and grey pictograms take the gradient while hovered.
   Triggers on the pictogram itself, or on the card it belongs to.              */
:where(.tile__picto, .step__picto, .ttile__picto, .tl__picto, .closing__art, .drop__icon) .picto {
  transform-origin: 50% 85%;
  -webkit-mask-image: linear-gradient(105deg, #000 36%, rgba(0,0,0,.18) 50%, #000 64%); mask-image: linear-gradient(105deg, #000 36%, rgba(0,0,0,.18) 50%, #000 64%);
  -webkit-mask-size: 320% 100%; mask-size: 320% 100%; -webkit-mask-position: 0 0; mask-position: 0 0;
}
:where(.tile__picto, .step__picto, .ttile__picto, .tl__picto, .closing__art, .drop__icon) .picto:hover,
.ttile:hover .picto, .drop:hover .picto {
  fill: url(#pg-brand);
  animation: pictoSpring 720ms var(--ease-expressive) both, pictoSweep 720ms var(--ease-standard) both;
}
@keyframes pictoSpring {
  0%   { transform: none; }
  28%  { transform: translateY(-9%) rotate(-7deg) scale(1.1); }
  56%  { transform: translateY(-3%) rotate(4deg) scale(1.07); }
  78%  { transform: translateY(-5%) rotate(-1.5deg) scale(1.07); }
  100% { transform: translateY(-4%) rotate(0) scale(1.06); }
}
@keyframes pictoSweep { from { -webkit-mask-position: 100% 0; mask-position: 100% 0; } to { -webkit-mask-position: 0 0; mask-position: 0 0; } }
/* the card-level lifts added earlier would fight the spring */
.ttile:hover .ttile__picto, .ttile.is-selected .ttile__picto, .drop:hover .drop__icon, .drop.is-over .drop__icon { transform: none; }


/* 29. Library icon: four separate books. Resting, the last one leans on the others;
   when the tile is hovered they stand up and line up shortest to tallest.       */
.lib { display: block; flex: none; overflow: visible; }
.lib__shelf { stroke: var(--cds-border-strong-01); }
.lib__book { transform: translate(var(--x), 31px) rotate(var(--lean));
  transition: transform 560ms cubic-bezier(.34, 1.36, .5, 1) var(--d); }
.board:hover .lib__book, .lib:hover .lib__book { transform: translate(var(--to), 31px) rotate(0deg); }


/* 30. Upload pictogram (timeline panel): its bracket and arrow are separate paths,
   so on hover the arrow rises out through the bracket and comes back in from below, on a loop. */
.tl__detail:hover .picto[data-picto="submit"], .picto[data-picto="submit"]:hover { animation: none; -webkit-mask-image: none; mask-image: none; overflow: hidden; }
.picto[data-picto="submit"] path { transition: transform var(--cds-duration-moderate-02) var(--ease-expressive); }
.tl__detail:hover .picto[data-picto="submit"] path:nth-of-type(2) { animation: uploadRise 1.15s var(--ease-expressive) infinite; }
.tl__detail:hover .picto[data-picto="submit"] path:nth-of-type(1) { animation: uploadCatch 1.15s var(--ease-expressive) infinite; }
@keyframes uploadRise {
  0%   { transform: translateY(0); opacity: 1; }
  42%  { transform: translateY(-9px); opacity: 0; }
  43%  { transform: translateY(12px); opacity: 0; }
  100% { transform: translateY(0); opacity: 1; }
}
@keyframes uploadCatch { 0%, 30%, 100% { transform: translateY(0); } 44% { transform: translateY(-1.2px); } 60% { transform: translateY(.4px); } }


/* 31. Submitted state: success hero + read-only submission view. */
.hero__check { display: block; width: 3.5rem; height: 3.5rem; margin-bottom: var(--cds-spacing-06); color: var(--cds-support-success); }
.hero__check circle { stroke-dasharray: 204; stroke-dashoffset: 204; animation: draw 600ms 250ms var(--ease-expressive) forwards; }
.hero__check path { stroke-dasharray: 40; stroke-dashoffset: 40; animation: draw 360ms 750ms var(--ease-expressive) forwards; }
.hero__title { outline: none; }
@media (min-width: 66rem) { .flow__main--wide { grid-column: 1 / span 10; } }


/* 32. 'Your story' tile: the six parts, each with pictogram, what it needs, and status. */
.slist__row { min-height: 4.25rem; gap: .875rem; padding: .625rem .5rem .625rem 0; }
.slist__art { flex: none; color: var(--cds-icon-secondary); }
.slist__text { flex: 1; min-width: 0; display: grid; gap: .125rem; }
.slist__name { font-weight: 600; }
.slist__hint { font-size: .75rem; line-height: 1.34; letter-spacing: .32px; color: var(--cds-text-secondary); }
.slist__row .count { display: inline-flex; align-items: center; gap: .375rem; white-space: nowrap; }
.slist__row.is-done .count { color: var(--cds-support-success); }
.slist__row:hover .slist__art .picto { fill: url(#pg-brand); animation: pictoSpring 720ms var(--ease-expressive) both; transform-origin: 50% 85%; }


/* 33. Overview tiles, stacked full width. Each tile: summary on the left, items across the rest.
   Below 66rem the summary sits on top; below 42rem the items fall back to a single list.        */
.ov-row > .ptile, .ov-row > .board { grid-column: 1 / -1; }
.wide__main { min-width: 0; }
@media (min-width: 66rem) {
  .wide { display: grid; grid-template-columns: 18rem minmax(0, 1fr); column-gap: var(--cds-spacing-08); align-items: start; }
  .wide .tile__head { margin-bottom: var(--cds-spacing-05); }
  .wide .ptile__top { flex-direction: column; align-items: flex-start; gap: 1rem; }
}
/* Your story: six parts as a grid of cells with hairlines between them */
@media (min-width: 42rem) {
  .slist { display: grid; grid-template-columns: repeat(3, minmax(0, 1fr)); gap: 1px; border-top: 0; background: var(--cds-border-subtle-01); box-shadow: 0 0 0 1px var(--cds-border-subtle-01); }
  .slist > li { display: flex; background: var(--cds-layer-01); }
  .slist__row { display: grid; grid-template-columns: auto minmax(0, 1fr); grid-template-areas: "art state" "text text"; align-content: start; row-gap: .875rem; column-gap: .75rem;
    min-height: 9rem; padding: 1rem; border-bottom: 0; }
  .slist__row:hover { padding: 1rem; }
  .slist__art { grid-area: art; }
  .slist__text { grid-area: text; }
  .slist__row .count { grid-area: state; justify-self: end; align-self: start; }
  .slist__row > .icon { display: none; }
  .wide .slist { margin-top: 0; }
}
@media (max-width: 65.98rem) { .wide .slist { margin-top: var(--cds-spacing-06); } }
/* The yearbook so far: sectors flow into as many columns as fit */
.board__list { display: grid; grid-template-columns: repeat(auto-fill, minmax(15rem, 1fr)); column-gap: var(--cds-spacing-07); border-top: 0; }
.board__row { border-bottom: 0; border-top: 1px solid var(--cds-border-subtle-01); }
@media (max-width: 65.98rem) { .wide .board__list { margin-top: var(--cds-spacing-05); } }


/* 34. Section icons ('Your story' tile): one animation each, played when the row is hovered.
   Shapes use pathLength="1" where they draw in, so a dash offset of 1 hides them and 0 shows them. */
.sico { display: block; flex: none; overflow: visible; fill: none; stroke: currentColor; stroke-width: .8; stroke-linejoin: round; transition: color var(--cds-duration-moderate-01); }
.sico * { transform-box: fill-box; transform-origin: center; }
.sico .acc { transition: stroke var(--cds-duration-moderate-02); }
:is(.slist__row:hover, .rv__sec:hover, .step__picto:hover, .step__picto.is-play) .sico { color: var(--cds-text-primary); }
:is(.slist__row:hover, .rv__sec:hover, .step__picto:hover, .step__picto.is-play) .sico .acc { stroke: var(--acc); }
.sico--details { --acc: var(--g-blue-a); }   .sico--story { --acc: var(--g-purple-a); }  .sico--impact { --acc: var(--g-green-a); }
.sico--assets { --acc: var(--g-magenta-a); } .sico--people { --acc: var(--g-cyan-a); }    .sico--approval { --acc: var(--g-green-a); }

/* details: the ring draws round and the figure nods */
.sico--details .ring { stroke-dasharray: 1; }
:is(.slist__row:hover, .rv__sec:hover, .step__picto:hover, .step__picto.is-play) .sico--details .ring { animation: sicoDraw 720ms var(--ease-expressive) both; }
:is(.slist__row:hover, .rv__sec:hover, .step__picto:hover, .step__picto.is-play) .sico--details .head { animation: sicoNod 720ms 160ms var(--ease-expressive) both; }
:is(.slist__row:hover, .rv__sec:hover, .step__picto:hover, .step__picto.is-play) .sico--details .body { animation: sicoShrug 720ms 160ms var(--ease-expressive) both; }

/* story: paper feeds up, two lines are typed, the keys tap in turn */
.sico--story .paper { transition: transform 420ms var(--ease-expressive); }
:is(.slist__row:hover, .rv__sec:hover, .step__picto:hover, .step__picto.is-play) .sico--story .paper { transform: translateY(-2.6px); }
.sico--story .ln { stroke-dasharray: 1; }
:is(.slist__row:hover, .rv__sec:hover, .step__picto:hover, .step__picto.is-play) .sico--story .ln { animation: sicoDraw 360ms 120ms var(--ease-standard) both; }
:is(.slist__row:hover, .rv__sec:hover, .step__picto:hover, .step__picto.is-play) .sico--story .ln2 { animation-delay: 420ms; }
:is(.slist__row:hover, .rv__sec:hover, .step__picto:hover, .step__picto.is-play) .sico--story .key { animation: sicoKey 380ms var(--ease-standard) both; }
:is(.slist__row:hover, .rv__sec:hover, .step__picto:hover, .step__picto.is-play) .sico--story .key:nth-of-type(2) { animation-delay: 80ms; }
:is(.slist__row:hover, .rv__sec:hover, .step__picto:hover, .step__picto.is-play) .sico--story .key:nth-of-type(3) { animation-delay: 160ms; }
:is(.slist__row:hover, .rv__sec:hover, .step__picto:hover, .step__picto.is-play) .sico--story .key:nth-of-type(4) { animation-delay: 240ms; }
:is(.slist__row:hover, .rv__sec:hover, .step__picto:hover, .step__picto.is-play) .sico--story path.key { animation-delay: 340ms; }

/* impact: three plants grow from the ground, shortest first */
.sico--impact .plant { transform-origin: 50% 100%; }
:is(.slist__row:hover, .rv__sec:hover, .step__picto:hover, .step__picto.is-play) .sico--impact .plant { animation: sicoGrow 640ms cubic-bezier(.34, 1.5, .5, 1) both; }
:is(.slist__row:hover, .rv__sec:hover, .step__picto:hover, .step__picto.is-play) .sico--impact .p1 { animation-delay: 110ms; }
:is(.slist__row:hover, .rv__sec:hover, .step__picto:hover, .step__picto.is-play) .sico--impact .p2 { animation-delay: 220ms; }

/* assets: the shutter snaps and the flash fires */
.sico--assets .ray { opacity: 0; transform-origin: 0% 100%; }
:is(.slist__row:hover, .rv__sec:hover, .step__picto:hover, .step__picto.is-play) .sico--assets .iris { animation: sicoShutter 560ms var(--ease-standard) both; }
:is(.slist__row:hover, .rv__sec:hover, .step__picto:hover, .step__picto.is-play) .sico--assets .lens { animation: sicoSqueeze 560ms var(--ease-standard) both; }
:is(.slist__row:hover, .rv__sec:hover, .step__picto:hover, .step__picto.is-play) .sico--assets .flash { animation: sicoBlink 560ms var(--ease-standard) both; }
:is(.slist__row:hover, .rv__sec:hover, .step__picto:hover, .step__picto.is-play) .sico--assets .ray { animation: sicoRay 560ms 60ms var(--ease-standard) both; }

/* people: two speech bubbles pop up one after the other */
.sico--people .bub { transform-origin: 30% 100%; }
:is(.slist__row:hover, .rv__sec:hover, .step__picto:hover, .step__picto.is-play) .sico--people .bubA { animation: sicoPop 460ms cubic-bezier(.34, 1.56, .5, 1) both; }
:is(.slist__row:hover, .rv__sec:hover, .step__picto:hover, .step__picto.is-play) .sico--people .bubB { animation: sicoPop 460ms 210ms cubic-bezier(.34, 1.56, .5, 1) both; }

/* approval: the boxes are ticked top to bottom, and stay ticked while hovered */
.sico--approval .tick { stroke: var(--cds-support-success); stroke-width: 1.1; stroke-dasharray: 1; stroke-dashoffset: 1; transition: stroke-dashoffset 260ms var(--ease-standard); }
:is(.slist__row:hover, .rv__sec:hover, .step__picto:hover, .step__picto.is-play) .sico--approval .tick { stroke-dashoffset: 0; }
:is(.slist__row:hover, .rv__sec:hover, .step__picto:hover, .step__picto.is-play) .sico--approval .t1 { transition-delay: 150ms; }
:is(.slist__row:hover, .rv__sec:hover, .step__picto:hover, .step__picto.is-play) .sico--approval .t2 { transition-delay: 300ms; }

@keyframes sicoDraw { from { stroke-dashoffset: 1; } to { stroke-dashoffset: 0; } }
@keyframes sicoNod { 0%, 100% { transform: none; } 35% { transform: translateY(-1.6px); } 65% { transform: translateY(.7px); } }
@keyframes sicoShrug { 0%, 100% { transform: none; } 40% { transform: translateY(-.9px); } }
@keyframes sicoKey { 0%, 100% { transform: none; } 45% { transform: translateY(1.1px); } }
@keyframes sicoGrow { from { transform: scaleY(.4); } to { transform: none; } }
@keyframes sicoShutter { 0%, 100% { transform: none; } 38% { transform: scale(.2); } }
@keyframes sicoSqueeze { 0%, 100% { transform: none; } 38% { transform: scale(.93); } }
@keyframes sicoBlink { 0%, 100% { stroke-width: .8; } 30% { stroke-width: 2.4; } }
@keyframes sicoRay { 0% { opacity: 0; transform: scale(.3); } 35% { opacity: 1; transform: none; } 100% { opacity: 0; transform: scale(1.35); } }
@keyframes sicoPop { 0% { transform: scale(0); opacity: 0; } 100% { transform: none; opacity: 1; } }


/* 35. Hero fits the first screen (side-by-side layout only): headline and artwork share the space
   above, the submission card sits at the bottom edge of the viewport instead of below the fold.
   The artwork shrinks with the viewport height so the card always has room.                    */
@media (min-width: 66rem) and (min-height: 38rem) {
  .hero { display: flex; flex-direction: column; min-height: calc(100svh - var(--shell-h)); padding-block: var(--cds-spacing-07); }
  .hero > .grid { flex: 1; grid-template-rows: minmax(0, 1fr) auto; row-gap: var(--cds-spacing-06); }
  .hero__art { max-width: min(37rem, calc(100svh - 21.5rem)); }
  .hero__art figcaption { margin-top: .5rem; }
  .wband { padding-block: var(--cds-spacing-06); }
  .wband__num b { font-size: 3.5rem; }
  .wband__num b.is-text { font-size: 2.5rem; }
}


/* 36. Milestone carousel: the selected card centred, neighbours peeking in at the edges, blurred and dimmed.
   Sized in cqw against the carousel's own width so the peek stays proportional.                              */
.tlc { container-type: inline-size; overflow: hidden;
  -webkit-mask-image: linear-gradient(90deg, transparent 0, #000 6%, #000 94%, transparent 100%); mask-image: linear-gradient(90deg, transparent 0, #000 6%, #000 94%, transparent 100%); }
.tlc__track { --w: 80cqw; display: flex; gap: var(--card-gap); transform: translateX(calc((100cqw - var(--w)) / 2 - var(--i) * (var(--w) + var(--card-gap))));
  transition: transform 560ms var(--ease-expressive); }
.tlc__card { flex: 0 0 var(--w); min-width: 0; display: flex; transition: filter 420ms var(--ease-standard), opacity 420ms var(--ease-standard), transform 560ms var(--ease-expressive); }
.tlc__inner { flex: 1; min-width: 0; display: flex; }
.tlc__inner > .tl__detail { flex: 1; animation: none; }
.tlc__card:not(.is-active) { filter: blur(2.5px); opacity: .42; transform: scale(.97); cursor: pointer; }
.tlc__card:not(.is-active):hover { filter: blur(1.2px); opacity: .7; }
@media (max-width: 41.98rem) { .tlc__track { --w: 88cqw; } }


/* 37. Carousel neighbours: visible enough to read as cards, still clearly secondary. */
.tlc { -webkit-mask-image: linear-gradient(90deg, transparent 0, #000 3.5%, #000 96.5%, transparent 100%); mask-image: linear-gradient(90deg, transparent 0, #000 3.5%, #000 96.5%, transparent 100%); }
.tlc__track { --w: 78cqw; }
.tlc__card:not(.is-active) { filter: blur(2px); opacity: .62; }
.tlc__card:not(.is-active):hover { filter: blur(1px); opacity: .85; }


/* 38. Milestone card columns: the date may wrap (after the dash only) instead of spilling into the next column. */
.tl__when { white-space: normal; text-wrap: balance; }
.tl__detail > * { min-width: 0; }
@media (min-width: 66rem) { .tl__detail { grid-template-columns: 11.5rem minmax(0, 1fr) 13rem; column-gap: var(--cds-spacing-07); } }


/* 39. Carousel ends. The track's shift is clamped between 'first card flush left' (0) and
   'last card flush right', so the end cards never sit beside empty space. */
.tlc__track { transform: translateX(clamp(
    calc(100cqw - var(--n) * var(--w) - (var(--n) - 1) * var(--card-gap)),
    calc((100cqw - var(--w)) / 2 - var(--i) * (var(--w) + var(--card-gap))),
    0px)); }
.tlc.is-start { -webkit-mask-image: linear-gradient(90deg, #000 0, #000 96.5%, transparent 100%); mask-image: linear-gradient(90deg, #000 0, #000 96.5%, transparent 100%); }
.tlc.is-end { -webkit-mask-image: linear-gradient(90deg, transparent 0, #000 3.5%, #000 100%); mask-image: linear-gradient(90deg, transparent 0, #000 3.5%, #000 100%); }


/* 40. With the timeline section parked, the tiles follow the hero directly: give them a section's worth of air. */
.hero + .sec--tight { padding-top: var(--cds-spacing-07); }


/* 41. Spacing above the tiles matches the gap between them (was 32px above, 8px between). */
.hero + .sec--tight { padding-top: var(--card-gap); }


/* 42. Prototype bar alignment: its contents start on the same left edge as the page (it sat 16px further out),
   and the "Viewing as" label and its dropdown are centred on one line instead of sharing a text baseline. */
.proto { min-height: 3rem; gap: .5rem 1.5rem; padding-inline: 1rem; }
@media (min-width: 42rem) { .proto { padding-inline: max(2rem, calc((100% - 99rem) / 2 + 2rem)); } }
.proto label { display: inline-flex; align-items: center; gap: .5rem; white-space: nowrap; }
.proto select { height: 2rem; line-height: 1; }
.proto .link, .proto .tag { line-height: 1; }


/* 43. 'Your story' summary side: label, title, status; one big percentage over a six-segment bar
   (one segment per part, filled by how much of that part is answered); the action pinned to the bottom. */
.ptile.wide { align-items: stretch; }
.pside { display: flex; flex-direction: column; gap: var(--cds-spacing-06); }
.pside__title { margin-top: .5rem; font-size: 1.25rem; line-height: 1.3; font-weight: 600; letter-spacing: 0; overflow-wrap: anywhere;
  display: -webkit-box; -webkit-box-orient: vertical; -webkit-line-clamp: 3; overflow: hidden; }
.pside__title + .muted { margin-top: .25rem; }
.pside__pct { display: flex; align-items: baseline; gap: .5rem; color: var(--cds-text-secondary); }
.pside__pct b { font-size: 3.5rem; line-height: 1; font-weight: 300; letter-spacing: -.5px; font-variant-numeric: tabular-nums; color: var(--cds-text-primary); }
.pside__segs { display: grid; grid-template-columns: repeat(6, minmax(0, 1fr)); gap: .25rem; margin: .875rem 0 .5rem; }
.pside__segs i { position: relative; display: block; height: .375rem; overflow: hidden; background: var(--cds-layer-accent-01); }
.pside__segs i::after { content: ""; position: absolute; inset: 0; background: var(--grad-accent); background-size: 600% 100%; background-position: calc(var(--k) * 20%) 0;
  transform: scaleX(var(--f)); transform-origin: left; animation: segIn 700ms var(--ease-expressive) both; animation-delay: calc(var(--k) * 60ms); }
.pside__cta { margin-top: auto; width: 100%; max-width: none; }
@media (max-width: 65.98rem) { .pside__cta { width: auto; max-width: 20rem; align-self: flex-start; } }
@keyframes segIn { from { transform: scaleX(0); } }


/* 44. 'The yearbook so far' summary side, matching 'Your story'. */
.board.wide { align-items: stretch; }
.pside__top { display: flex; justify-content: space-between; align-items: flex-start; gap: 1rem; }
.pside__foot { margin-top: auto; display: grid; gap: .5rem; justify-items: start; }
.pside__foot .helper { margin-top: 0; }


/* 45. Card rows: the space to the left and right of the cards equals the gap between them.
   With 24px of padding inside each card, its content still starts on the page's 32px text edge. */
.sec--tight > .grid { padding-inline: var(--card-gap); }


/* 46. One spacing value for the card rows: 32px at the sides and 32px between cards (16px on phones,
   where the page margin itself is 16px). */
:root { --card-gap: 1rem; }
@media (min-width: 42rem) { :root { --card-gap: 2rem; } }


/* 47. Fit-to-screen hero: the headline is also limited by viewport height, so a short window
   does not push the submission card below the fold. */
@media (min-width: 66rem) and (min-height: 38rem) {
  .hero__title { font-size: clamp(2rem, min(1.2rem + 3.6vw, 6.6svh), 3.75rem); }
  .hero__lede { margin-top: var(--cds-spacing-05); }
  .hero__cta { margin-top: var(--cds-spacing-06); }
}


/* 48. Stories by sector, empty state: sectors with nothing yet are listed but quiet. */
.board__row.is-zero .board__name { color: var(--cds-text-secondary); }
.board__row.is-zero .board__pts b { font-weight: 400; color: var(--cds-text-helper); }
.board__row.is-zero.is-me .board__name { color: var(--cds-text-primary); }


/* 49. The animated section icons on the story pages: step headers, the check page and the submitted record. */
.sico--review { --acc: var(--g-blue-a); }
.sico--review .trail { stroke-dasharray: 1; stroke-dashoffset: 1; }
:is(.slist__row:hover, .rv__sec:hover, .step__picto:hover, .step__picto.is-play) .sico--review .plane { animation: sicoFly 760ms var(--ease-expressive) both; }
:is(.slist__row:hover, .rv__sec:hover, .step__picto:hover, .step__picto.is-play) .sico--review .trail { animation: sicoTrail 760ms 80ms var(--ease-standard) both; }
:is(.slist__row:hover, .rv__sec:hover, .step__picto:hover, .step__picto.is-play) .sico--review .t1 { animation-delay: 180ms; }
@keyframes sicoFly { 0%, 100% { transform: none; } 45% { transform: translate(2.6px, -2.6px); } }
@keyframes sicoTrail { 0% { stroke-dashoffset: 1; opacity: 1; } 55% { stroke-dashoffset: 0; opacity: 1; } 100% { stroke-dashoffset: 0; opacity: 0; } }

.step__picto { color: var(--cds-text-secondary); }
.step__picto .sico { stroke-width: .7; }
.step__picto .sico .acc { stroke: var(--acc); }
.rv__art { display: grid; place-items: center; flex: none; color: var(--cds-text-secondary); }
.rv__head .st { flex: none; }


/* 50. Theme tile icons: the section-icon family, accent taken from the theme's tone. Animate on tile hover;
   a selected tile keeps its accent. */
.ttile__picto { color: var(--cds-text-secondary); }
.ttile .sico { --acc: var(--tone); stroke-width: .75; }
.ttile:hover .sico, .ttile.is-selected .sico { color: var(--cds-text-primary); }
.ttile:hover .sico .acc, .ttile.is-selected .sico .acc { stroke: var(--acc); }

.sico--eng .gear { transition: transform 640ms var(--ease-expressive); }
.ttile:hover .sico--eng .gear { transform: rotate(45deg); }
.ttile:hover .sico--eng .bl { animation: sicoOpenL 640ms var(--ease-expressive) both; }
.ttile:hover .sico--eng .brr { animation: sicoOpenR 640ms var(--ease-expressive) both; }
.ttile:hover .sico--eng .sl { animation: sicoSlash 640ms var(--ease-expressive) both; }

.sico--ai .lt { stroke-dasharray: 1; }
.ttile:hover .sico--ai .lt { animation: sicoDraw 460ms var(--ease-standard) both; }
.ttile:hover .sico--ai .l1 { animation-delay: 300ms; animation-duration: 240ms; }
.ttile:hover .sico--ai .spark { animation: sicoSpark 720ms var(--ease-expressive) both; }
.sico--ai .spark2 { opacity: 0; }
.ttile.is-selected .sico--ai .spark2 { opacity: 1; }
.ttile:hover .sico--ai .spark2 { animation: sicoTwinkle 720ms 220ms var(--ease-standard) both; }

.sico--cost .trend { stroke-dasharray: 1; }
.ttile:hover .sico--cost .trend { animation: sicoDraw 620ms var(--ease-standard) both; }
.ttile:hover .sico--cost .head { animation: sicoPop 260ms 520ms var(--ease-standard) both; }
.ttile:hover .sico--cost .coin { animation: sicoFlip 680ms var(--ease-expressive) both; }

.sico--work .idea { stroke-dasharray: 1; }
.ttile:hover .sico--work .idea { animation: sicoDraw 620ms var(--ease-standard) both; }
.sico--work .beam { opacity: 0; }
.ttile.is-selected .sico--work .beam { opacity: 1; }
.ttile:hover .sico--work .beam { animation: sicoBeam 760ms 260ms var(--ease-standard) both; }

@keyframes sicoOpenL { 0%, 100% { transform: none; } 45% { transform: translateX(-1.6px); } }
@keyframes sicoOpenR { 0%, 100% { transform: none; } 45% { transform: translateX(1.6px); } }
@keyframes sicoSlash { 0%, 100% { transform: none; } 45% { transform: rotate(-14deg); } }
@keyframes sicoSpark { 0% { transform: none; } 45% { transform: rotate(90deg) scale(1.3); } 100% { transform: rotate(180deg); } }
@keyframes sicoTwinkle { 0% { opacity: 0; transform: scale(.3); } 50% { opacity: 1; transform: scale(1.25); } 100% { opacity: 1; transform: none; } }
@keyframes sicoFlip { 0%, 100% { transform: none; } 30% { transform: translateY(-2.2px) scaleX(.12); } 60% { transform: translateY(-2.2px) scaleX(1); } }
@keyframes sicoBeam { 0% { opacity: 0; transform: scale(.82); } 45% { opacity: 1; transform: none; } 100% { opacity: 1; transform: none; } }

/* 51. A redraw within a step leaves the header icon where it is: no second entrance. */
.step__picto.is-still { animation: none; }

</style>
</head>
<body>
  <a class="skip-link" href="#main">Skip to main content</a>

  <!-- Gradients for expressive pictograms (IBM Design Language: blends within 30–60 values) -->
  <svg width="0" height="0" style="position:absolute" aria-hidden="true" focusable="false"><defs>
    <linearGradient id="pg-blue" gradientUnits="userSpaceOnUse" x1="0" y1="32" x2="32" y2="0"><stop offset="0" style="stop-color:var(--g-blue-a)"/><stop offset="1" style="stop-color:var(--g-blue-b)"/></linearGradient>
    <linearGradient id="pg-purple" gradientUnits="userSpaceOnUse" x1="0" y1="32" x2="32" y2="0"><stop offset="0" style="stop-color:var(--g-purple-a)"/><stop offset="1" style="stop-color:var(--g-purple-b)"/></linearGradient>
    <linearGradient id="pg-teal" gradientUnits="userSpaceOnUse" x1="0" y1="32" x2="32" y2="0"><stop offset="0" style="stop-color:var(--g-teal-a)"/><stop offset="1" style="stop-color:var(--g-teal-b)"/></linearGradient>
    <linearGradient id="pg-magenta" gradientUnits="userSpaceOnUse" x1="0" y1="32" x2="32" y2="0"><stop offset="0" style="stop-color:var(--g-magenta-a)"/><stop offset="1" style="stop-color:var(--g-magenta-b)"/></linearGradient>
    <linearGradient id="pg-cyan" gradientUnits="userSpaceOnUse" x1="0" y1="32" x2="32" y2="0"><stop offset="0" style="stop-color:var(--g-cyan-a)"/><stop offset="1" style="stop-color:var(--g-cyan-b)"/></linearGradient>
    <linearGradient id="pg-green" gradientUnits="userSpaceOnUse" x1="0" y1="32" x2="32" y2="0"><stop offset="0" style="stop-color:var(--g-green-a)"/><stop offset="1" style="stop-color:var(--g-green-b)"/></linearGradient>
    <linearGradient id="pg-yellow" gradientUnits="userSpaceOnUse" x1="0" y1="32" x2="32" y2="0"><stop offset="0" style="stop-color:var(--g-yellow-a)"/><stop offset="1" style="stop-color:var(--g-yellow-b)"/></linearGradient>
    <linearGradient id="pg-brand" gradientUnits="userSpaceOnUse" x1="0" y1="32" x2="32" y2="0"><stop offset="0" style="stop-color:var(--g-blue-a)"/><stop offset=".55" style="stop-color:var(--g-purple-a)"/><stop offset="1" style="stop-color:var(--g-magenta-a)"/></linearGradient>
  </defs></svg>

  <!-- UI shell -->
  <header class="hdr" id="hdr" role="banner"></header>
  <div class="sidenav" id="sidenav" hidden></div>

  <!-- Views are mounted here by the inline app: Overview · Submission flow · Confirmation -->
  <main id="main" tabindex="-1"></main>

  <div class="toasts" id="toasts" role="region" aria-live="polite" aria-label="Notifications"></div>
  <div id="modal-root"></div>
  <canvas class="confetti" id="confetti" aria-hidden="true"></canvas>

  <script>
/* ==========================================================================
   IBM Yearbook Submission Portal · contributor prototype
   Vanilla JS, no build step. Structure:

   1. Content & config      (form model, timeline, themes, sample data)
   2. Icons
   3. State & persistence
   4. Derived data          (dates, completion, stories by sector)
   5. UI services           (toast, modal, confetti, count-up)
   6. Shell                 (Header, SideNav, PrototypeBar)
   7. Overview view         (Hero, WindowBand, Timeline, ProgressTile, Leaderboard, Stories, StoryParts)
   8. Submission flow       (FlowHeader, ProgressIndicator, Step forms, Rail, Review)
   9. Box uploader          (simulated: nothing leaves the browser)
   10. Confirmation view
   11. Events, router, init
   ========================================================================== */
(() => {
'use strict';

/* 1. Content & config ===================================================== */

const CONFIG = {
  SP_SITE_URL: 'https://ibm.sharepoint.com/sites/2026Yearbook_DEPT',
  SP_LIST_NAME: 'YearbookSubmissions',
  SP_LIBRARY_NAME: 'YearbookAssets',
  LOCAL_SUMMARY_URL: './data/summary.json'
};

const isSharePoint = () => location.hostname.endsWith('.sharepoint.com') || location.hostname.endsWith('.sharepoint-df.com');
const spBaseUrl = () => ((window._spPageContextInfo && window._spPageContextInfo.webAbsoluteUrl) || CONFIG.SP_SITE_URL).replace(/\/+$/, '');
const spSiteRelPath = () => { try { return new URL(spBaseUrl()).pathname.replace(/\/+$/, ''); } catch (e) { return ''; } };

const STORAGE_KEY = 'yb26-portal-v1';
const EDITION = 'FNC India Yearbook 2026';

// PLACEHOLDER LISTS. The source form says "Select your answer" without values;
// replace with the confirmed sector, service-line, market and content-type lists.
const SECTORS = ['Banking & Financial Markets', 'Insurance', 'Communications & Media', 'Industrial & Manufacturing', 'Retail & Consumer', 'Energy & Utilities', 'Healthcare & Life Sciences', 'Public Sector'];
const SERVICE_LINES = ['Application Development', 'Application Management', 'Data & AI', 'Cloud Engineering', 'Enterprise Applications', 'Quality Engineering', 'Finance & Operations', 'Cybersecurity'];
const MARKETS = ['Americas', 'EMEA', 'APAC', 'Japan', 'India & South Asia'];
const CONTENT_TYPES = ['Client success story', 'Innovation / accelerator', 'Team achievement', 'People milestone', 'Award & recognition'];

// Themes and sub-topics, in the order given in the data collection form (Page 2, Q6).
const THEMES = [
  { id: 'eng', name: 'Engineering Stories from FNC India', tone: 'blue',
    subs: ['Accelerator / IP built', 'ADU – Delivery platform engineered'] },
  { id: 'ai', name: 'AI & Agentic Delivery', tone: 'purple',
    subs: ['AI-augmented SDLC workflows', 'Agentic Operations reconciliation & close', 'Agentic Transformation', 'Data & Platform modernization – Architecture level support', 'Reusable assets across markets', 'Tech-led delivery examples'] },
  { id: 'cost', name: 'Cost of Delivery & Efficiency', tone: 'teal',
    subs: ['Consumption mix shift', 'GD leverage stories', 'Automation-led savings', 'Pyramid optimization'] },
  { id: 'work', name: 'Workforce Transformation', tone: 'magenta',
    subs: ['Talent build & skills shift', 'Career journeys & alumni', 'New role archetypes'] },
];

// Project timeline (WBS plan, Nov 2026 – Jan 2027).
const TIMELINE = [
  { id: 1, start: '2026-11-30', end: '2026-11-30', label: '30 Nov', title: 'Finalize submission form', tone: 'blue', owner: 'Yearbook core team',
    you: 'The questions you will answer are being locked in. Nothing is needed from you yet.' },
  { id: 2, start: '2026-12-02', end: '2026-12-02', label: '02 Dec', title: 'Identify Sector / SL SPOCs', tone: 'blue', owner: 'Sector and Service Line leadership',
    you: 'Each sector and service line names a single point of contact. They are your first stop for questions about your story.' },
  { id: 3, start: '2026-12-04', end: '2026-12-04', label: '04 Dec', title: 'Yearbook kickoff', tone: 'blue', owner: 'Yearbook core team',
    you: 'The kickoff introduces the themes, what makes a strong story, and how this portal works.' },
  { id: 4, start: '2026-12-07', end: '2026-12-18', label: '07–18 Dec', title: 'Content submission', tone: 'blue', owner: 'Contributors', flag: 'action',
    you: 'This is your window. Submit your story, photos and videos by 18 Dec. Drafts save as you go, so you can finish across several sittings.' },
  { id: 5, start: '2026-12-21', end: '2027-01-08', label: '21 Dec – 08 Jan', title: 'HTML generation & first version', tone: 'purple', owner: 'Yearbook core team',
    you: 'Submitted stories are built into the first version of the yearbook. The content owner may be contacted for clarifications.' },
  { id: 6, start: '2027-01-08', end: '2027-01-08', label: 'By 08 Jan', title: 'Finalize hosting platform', tone: 'purple', owner: 'Yearbook core team',
    you: 'The team confirms where the yearbook will live. Nothing is needed from you.' },
  { id: 7, start: '2027-01-11', end: '2027-01-15', label: '11–15 Jan', title: 'Draft review by Sector / SL leads', tone: 'blue', owner: 'Sector and Service Line leads', flag: 'maybe',
    you: 'Leads review the draft, and comments are captured and tracked. You may be asked for edits to your story.' },
  { id: 8, start: '2027-01-18', end: '2027-01-22', label: '18–22 Jan', title: 'Finalize based on review comments', tone: 'blue', owner: 'Yearbook core team with contributors', flag: 'maybe',
    you: 'Review comments are worked in and stories are finalised. Watch for requests on your story.' },
  { id: 9, start: '2027-01-28', end: '2027-01-28', label: '28 Jan', title: 'Final hosting', tone: 'blue', owner: 'Yearbook core team',
    you: 'The final yearbook is deployed to its hosting platform.' },
  { id: 10, start: '2027-01-29', end: '2027-01-29', label: '29 Jan', title: 'Publish the yearbook', tone: 'green', owner: 'Everyone',
    you: 'The yearbook goes live. Find your story and share it with your team.' },
];
const WINDOW = { start: '2026-12-07', end: '2026-12-18' };
// 'Road to publication' (milestone carousel) is parked for now. Set to true to bring the section and its hero links back.
const SHOW_TIMELINE = false;

const SECTIONS = [
  { id: 'details', title: 'Submission details', intro: 'Tell us about your business vertical, practice, and the person submitting this story.' },
  { id: 'story', title: 'Your story', intro: 'Share the story, achievement, or milestone you would like to feature in the Yearbook.' },
  { id: 'impact', title: 'Context & impact', intro: 'Help us understand the significance of this story and the business value, outcomes, or impact it represents.' },
  { id: 'assets', title: 'Visual assets', intro: 'Share relevant photographs, videos, and supporting visual assets to bring your story to life.' },
  { id: 'people', title: 'People & quotes', intro: 'Highlight the people behind the story through leadership perspectives, employee contributions, and testimonials.' },
  { id: 'approval', title: 'Review & approval', intro: 'Confirm that the content and supporting assets have been reviewed and are ready for publication.' },
];
const STEPS = [...SECTIONS, { id: 'review', title: 'Check & submit', intro: 'A final look before the story goes to the yearbook team. Any section can be reopened for changes.' }];

// Box upload rules (files are uploaded via IBM Box File Request and logged here for preview).
const UPLOADERS = {
  assets:  { title: 'Photos, videos and audio', max: 5, maxMB: 500, accept: ['image', 'video', 'audio'], folder: 'Assets' },
  logo:    { title: 'Client logo', max: 1, maxMB: 25, accept: ['image'], folder: 'Client logo' },
  fpPhoto: { title: 'Photograph', max: 1, maxMB: 50, accept: ['image'], folder: 'Featured people' },
};

// Live aggregate counts loaded from CONFIG.SUMMARY_URL (data/summary.json).
let summaryData = {
  updatedAt: null,
  total: 0,
  sectors: Object.fromEntries(SECTORS.map(s => [s, 0])),
};

/* 2. Icons ================================================================= */
// Drawn on Carbon's 32px icon grid. Swap for @carbon/icons(-react) in production.
const ICONS = {
  arrowRight: 'M4 16h23M18 7l9 9-9 9', checkmark: 'M6 16.5l7 7L26 9', arrowLeft: 'M28 16H5M14 7l-9 9 9 9', close: 'M8 8l16 16M24 8L8 24',
  chevronDown: 'M8 12l8 8 8-8', chevronRight: 'M12 8l8 8-8 8', add: 'M16 7v18M7 16h18', menu: 'M4 9h24M4 16h24M4 23h24',
  cloudUpload: 'M11 24H9a6 6 0 0 1-1-11.9A8 8 0 0 1 23.7 11 6.5 6.5 0 0 1 23 24h-2M16 28V15M11.5 19.5L16 15l4.5 4.5',
  trash: 'M5 8h22M12 8V4h8v4M8 8l1 20h14l1-20M13 13v10M19 13v10',
  warning: 'M16 4L2.5 28h27L16 4zM16 12v8M16 23v2', info: 'M16 3a13 13 0 1 0 0 26 13 13 0 0 0 0-26zM16 14v9M16 9v2',
  lock: 'M8 14h16v14H8zM11 14V9a5 5 0 0 1 10 0v5',
  trophy: 'M10 4h12v10a6 6 0 0 1-12 0V4zM10 7H5v3a5 5 0 0 0 5 5M22 7h5v3a5 5 0 0 1-5 5M16 20v6M10 28h12',
  calendar: 'M5 6h22v21H5zM5 12h22M10 3v5M22 3v5',
  image: 'M4 5h24v22H4zM4 23l7-8 5 5 4-4 8 9M20 10.5a1.5 1.5 0 1 0 3 0 1.5 1.5 0 0 0-3 0',
  video: 'M3 8h18v16H3zM21 13l8-4v14l-8-4', play: 'M10 6v20l16-10z',
  audio: 'M12 23V6l14-3v17M12 23a4 4 0 1 1-8 0 4 4 0 0 1 8 0zM26 20a4 4 0 1 1-8 0 4 4 0 0 1 8 0z',
  user: 'M16 4a5 5 0 1 0 0 10 5 5 0 0 0 0-10zM6 28v-3a7 7 0 0 1 7-7h6a7 7 0 0 1 7 7v3',
  sun: 'M16 10a6 6 0 1 0 0 12 6 6 0 0 0 0-12zM16 2v4M16 26v4M2 16h4M26 16h4M6.1 6.1l2.8 2.8M23.1 23.1l2.8 2.8M6.1 25.9l2.8-2.8M23.1 8.9l2.8-2.8',
  moon: 'M14 4a12 12 0 1 0 14 14A10 10 0 0 1 14 4z', time: 'M16 3a13 13 0 1 0 0 26 13 13 0 0 0 0-26zM16 8v8l5 5',
  edit: 'M5 27h22M8 21L21 8l4 4-13 13H8v-4z', launch: 'M26 18v8H6V6h8M18 5h9v9M27 5L15 17', folder: 'M3 7h9l3 4h14v15H3z',
  star: 'M16 3l4 8.5 9.3 1.2-6.8 6.5 1.7 9.3L16 24l-8.2 4.5 1.7-9.3-6.8-6.5L12 11.5z',
  book: 'M5 5h9a2 2 0 0 1 2 2v20a2 2 0 0 0-2-2H5zM27 5h-9a2 2 0 0 0-2 2v20a2 2 0 0 1 2-2h9z',
  quote: 'M5 24v-7a9 9 0 0 1 7-9M5 17h8v7H5zM18 24v-7a9 9 0 0 1 7-9M18 17h8v7h-8z',
  camera: 'M4 9h6l2-4h8l2 4h6v17H4zM16 12.5a5 5 0 1 0 0 10 5 5 0 0 0 0-10z',
  target: 'M16 3a13 13 0 1 0 0 26 13 13 0 0 0 0-26zM16 9a7 7 0 1 0 0 14 7 7 0 0 0 0-14zM16 14.5a1.5 1.5 0 1 0 0 3 1.5 1.5 0 0 0 0-3z',
  chart: 'M4 4v24h24M9 21l6-7 5 4 7-10', shield: 'M16 3l11 4v8c0 7-4.5 11.5-11 14C9.5 26.5 5 22 5 15V7l11-4zM11 15.5l4 4 6.5-7',
  sunrise: 'M3 25h26M8 25a8 8 0 0 1 16 0M16 6v6M5.5 13.5l3.5 3.5M26.5 13.5L23 17',
  retry: 'M26 16a10 10 0 1 1-3-7.1M26 4v6h-6', view: 'M2 16s5-9 14-9 14 9 14 9-5 9-14 9S2 16 2 16zM16 11.5a4.5 4.5 0 1 0 0 9 4.5 4.5 0 0 0 0-9z',
};
const icon = (name, size = 16, cls = '') =>
  `<svg class="icon ${cls}" width="${size}" height="${size}" viewBox="0 0 32 32" fill="none" stroke="currentColor" stroke-width="2" stroke-linejoin="miter" aria-hidden="true" focusable="false"><path d="${ICONS[name] || ''}"/></svg>`;

// Progress-indicator status set (Carbon: CheckmarkOutline, Incomplete, CircleDash, Warning).
function stIcon(kind, size = 16) {
  const open = `<svg class="st st--${kind}" width="${size}" height="${size}" viewBox="0 0 16 16" fill="none" stroke="currentColor" aria-hidden="true">`;
  switch (kind) {
    case 'done': case 'ok': return `${open}<circle cx="8" cy="8" r="6.5"/><path d="M5 8.3l2.1 2.1L11 6.3"/></svg>`;
    case 'current': return `${open}<circle cx="8" cy="8" r="6.5"/><path d="M8 1.5a6.5 6.5 0 0 0 0 13z" fill="currentColor" stroke="none"/></svg>`;
    case 'warn': return `${open}<path d="M8 2L1.5 13.5h13L8 2zM8 6.5v3.5M8 11.2v1"/></svg>`;
    case 'err': return `${open}<circle cx="8" cy="8" r="6.5"/><path d="M8 4.5v4.5M8 10.5v1"/></svg>`;
    default: return `${open}<circle cx="8" cy="8" r="6.5" stroke-dasharray="2.4 2.15"/></svg>`;
  }
}
/* Pictograms ---------------------------------------------------------------
   Official IBM pictograms (@carbon/pictograms, Apache-2.0) are fetched once from
   jsDelivr and inlined so they take currentColor or a gradient. Only shape
   elements and geometry attributes are copied across. If the CDN is unreachable
   the thin-line fallback icon stays in place.
   key: [pictogram file name, fallback icon]                                  */
const PICTO_CDN = 'https://cdn.jsdelivr.net/npm/@carbon/pictograms@12/svg/';
const PICTOS = {
  details: ['user--profile', 'user'], story: ['selectric-typewriter', 'edit'], impact: ['growth', 'chart'],
  assets: ['camera', 'camera'], people: ['speech', 'quote'], approval: ['review-checklist', 'shield'], review: ['rocket', 'star'],
  eng: ['engineer', 'target'], ai: ['generate--ai', 'star'], cost: ['reducing-cost', 'chart'], work: ['growth--mindset', 'user'],
  upload: ['cloud--upload', 'cloudUpload'],
  india: ['india--south-asia', 'info'],
  spocs: ['teammates', 'user'], kickoff: ['presentation', 'calendar'], submit: ['upload--01', 'cloudUpload'], build: ['front-end--development', 'edit'],
  platform: ['cloud--platform', 'folder'], magnify: ['magnify', 'view'], pencil: ['pencil', 'edit'], rocket: ['rocket', 'star'],
};
const M_PICTO = { 1: 'approval', 2: 'spocs', 3: 'kickoff', 4: 'submit', 5: 'build', 6: 'platform', 7: 'magnify', 8: 'pencil', 9: 'upload', 10: 'rocket' };
const pictoCache = new Map();

function picto(key, size = 48, o = {}) {
  const fill = o.grad ? `url(#pg-${o.grad})` : 'currentColor';
  const pos = o.x != null ? `x="${o.x}" y="${o.y}"` : '';
  const inner = pictoCache.get(key);
  if (inner) return `<svg class="picto ${o.cls || ''}" data-picto="${key}" ${pos} width="${size}" height="${size}" viewBox="0 0 32 32" fill="${fill}" aria-hidden="true" focusable="false">${inner}</svg>`;
  const fb = (PICTOS[key] || [])[1];
  return `<svg class="picto is-fallback ${o.cls || ''}" data-picto="${key}" data-fill="${fill}" ${pos} width="${size}" height="${size}" viewBox="0 0 32 32" fill="none" stroke="${fill}" stroke-width=".9" aria-hidden="true" focusable="false"><path d="${ICONS[fb] || ''}"/></svg>`;
}
function hydratePictos() {
  document.querySelectorAll('svg.picto.is-fallback').forEach(el => {
    const inner = pictoCache.get(el.dataset.picto); if (!inner) return;
    el.classList.remove('is-fallback'); el.removeAttribute('stroke'); el.removeAttribute('stroke-width');
    el.setAttribute('fill', el.dataset.fill); el.innerHTML = inner;
  });
}
function loadPictos() {
  const SAFE = { path: ['d'], circle: ['cx', 'cy', 'r'], rect: ['x', 'y', 'width', 'height', 'rx', 'ry'], ellipse: ['cx', 'cy', 'rx', 'ry'], polygon: ['points'], polyline: ['points'], line: ['x1', 'y1', 'x2', 'y2'] };
  try { Object.entries(JSON.parse(sessionStorage.getItem('yb26-pictos') || '{}')).forEach(([k, v]) => pictoCache.set(k, v)); } catch (e) { /* ignore */ }
  const todo = Object.keys(PICTOS).filter(k => !pictoCache.has(k));
  if (!todo.length || !window.fetch) return;
  Promise.all(todo.map(k => fetch(PICTO_CDN + PICTOS[k][0] + '.svg').then(r => r.ok ? r.text() : '').then(txt => {
    if (!txt) return;
    const doc = new DOMParser().parseFromString(txt, 'image/svg+xml'), out = [];
    doc.querySelectorAll(Object.keys(SAFE).join(',')).forEach(el => {
      const tag = el.tagName.toLowerCase();
      if (/transparent/i.test(el.id || '') || /fill:\s*none/.test(el.getAttribute('style') || '')) return;
      out.push(`<${tag} ${SAFE[tag].filter(a => el.hasAttribute(a)).map(a => `${a}="${el.getAttribute(a).replace(/[^\w\s.,\-+]/g, '')}"`).join(' ')}/>`);
    });
    if (out.length) pictoCache.set(k, out.join(''));
  }).catch(() => {}))).then(() => {
    hydratePictos();
    try { sessionStorage.setItem('yb26-pictos', JSON.stringify(Object.fromEntries(pictoCache))); } catch (e) { /* ignore */ }
  });
}

const spinner = () => `<svg class="spin" viewBox="0 0 16 16" fill="none" stroke="currentColor" stroke-width="2" aria-hidden="true"><path d="M8 1.5A6.5 6.5 0 1 1 1.5 8" /></svg>`;

/* 3. State & persistence =================================================== */

const $ = (s, r = document) => r.querySelector(s);
const $$ = (s, r = document) => [...r.querySelectorAll(s)];
const esc = s => String(s ?? '').replace(/[&<>"']/g, c => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]));
const clamp = (n, a, b) => Math.max(a, Math.min(b, n));
const num = n => Number(n).toLocaleString('en-GB');
const reducedMotion = () => window.matchMedia('(prefers-reduced-motion: reduce)').matches;

const emptyForm = () => ({
  sector: '', serviceLine: '', submittedBy: '', email: '', owner: '',
  theme: '', subTheme: '', market: '', title: '', contentType: '', summary: '', fullContent: '', highlights: '',
  clientContext: '', contribution: '', impact: '', people: [],
  assets: [], logo: [],
  featured: '', fpName: '', fpRole: '', fpQuote: '', fpPhoto: [],
  reviewed: '', approver: '', cleared: '',
});
const freshState = () => ({ form: emptyForm(), step: 0, draftId: '', stories: [], submitted: null, theme: 'g100' });

let state = freshState();
const ui = { view: 'overview', milestone: null, pendingScroll: null, celebrate: false };
const blobs = new Map();       // file id -> object URL (session only)
const localFiles = new Map();  // file id -> File object (session only, for SharePoint upload/retry)

function ensureDraftId() {
  if (state.draftId) return state.draftId;
  const f = state.form;
  const initials = (f.sector || 'YB').split(/[^A-Za-z]+/).filter(Boolean).map(x => x[0]).join('').slice(0, 2).toUpperCase() || 'YB';
  state.draftId = `YB26-${initials}-${String(140 + Math.floor(Math.random() * 860)).padStart(4, '0')}`;
  save();
  return state.draftId;
}

async function getSpDigest() {
  const res = await fetch(`${spBaseUrl()}/_api/contextinfo`, {
    method: 'POST',
    headers: { 'Accept': 'application/json;odata=nometadata' },
    credentials: 'same-origin',
  });
  if (!res.ok) throw new Error(`SharePoint auth check failed (${res.status})`);
  const data = await res.json();
  return data.FormDigestValue;
}

async function loadSummary() {
  try {
    if (isSharePoint()) {
      const url = `${spBaseUrl()}/_api/web/lists/getbytitle('${encodeURIComponent(CONFIG.SP_LIST_NAME)}')/items?$select=Sector&$top=5000`;
      const res = await fetch(url, {
        headers: { 'Accept': 'application/json;odata=nometadata' },
        credentials: 'same-origin',
      });
      if (!res.ok) return;
      const data = await res.json();
      const counts = Object.fromEntries(SECTORS.map(s => [s, 0]));
      const items = data.value || [];
      items.forEach(it => { if (it.Sector && Object.prototype.hasOwnProperty.call(counts, it.Sector)) counts[it.Sector] += 1; });
      summaryData = { updatedAt: new Date().toISOString(), total: items.length, sectors: counts };
      if (ui.view === 'overview') renderOverview();
      return;
    }
    const res = await fetch(CONFIG.LOCAL_SUMMARY_URL, { cache: 'no-store' });
    if (!res.ok) return;
    const data = await res.json();
    if (data && typeof data === 'object' && data.sectors) {
      summaryData = {
        updatedAt: data.updatedAt || null,
        total: Number(data.total) || 0,
        sectors: { ...Object.fromEntries(SECTORS.map(s => [s, 0])), ...data.sectors },
      };
      if (ui.view === 'overview') renderOverview();
    }
  } catch (e) { /* offline or list not yet created: keep zeroed fallback */ }
}

function load() {
  try {
    const raw = localStorage.getItem(STORAGE_KEY);
    if (!raw) return;
    const saved = JSON.parse(raw);
    state = { ...freshState(), ...saved, form: { ...emptyForm(), ...(saved.form || {}) } };
    // Uploads cannot survive a reload: mark anything unfinished as interrupted.
    ['assets', 'logo', 'fpPhoto'].forEach(k => state.form[k].forEach(f => {
      if (f.status === 'uploading' || f.status === 'queued') { f.status = 'error'; f.error = 'Upload interrupted'; }
    }));
  } catch (e) { /* storage unavailable: run in memory */ }
}
let saveTimer;
function save() {
  const el = $('#saved');
  if (el) { el.classList.add('is-saving'); el.lastElementChild.textContent = 'Saving…'; }
  clearTimeout(saveTimer);
  saveTimer = setTimeout(() => {
    try { localStorage.setItem(STORAGE_KEY, JSON.stringify(state)); } catch (e) { /* ignore */ }
    const s = $('#saved');
    if (s) { s.classList.remove('is-saving'); s.lastElementChild.textContent = 'Draft saved'; }
  }, 350);
}

/* 4. Derived data ========================================================== */

const parseDate = s => { const [y, m, d] = s.split('-').map(Number); return new Date(y, m - 1, d); };
function today() {
  const n = new Date();
  return new Date(n.getFullYear(), n.getMonth(), n.getDate());
}
const dayDiff = (a, b) => Math.round((b - a) / 864e5);
const fmtDate = (d, year = false) => d.toLocaleDateString('en-GB', { day: 'numeric', month: 'short', ...(year ? { year: 'numeric' } : {}) });
function mStatus(m) { const t = today(); return t > parseDate(m.end) ? 'done' : t >= parseDate(m.start) ? 'current' : 'upcoming'; }
const nextMilestone = () => TIMELINE.find(m => mStatus(m) !== 'done') || TIMELINE[TIMELINE.length - 1];
function windowPhase() {
  const t = today(), s = parseDate(WINDOW.start), e = parseDate(WINDOW.end);
  if (t < s) return { phase: 'before', days: dayDiff(t, s) };
  if (t > e) return { phase: 'after', days: 0 };
  return { phase: 'open', days: dayDiff(t, e), elapsed: (dayDiff(s, t) + 1) / (dayDiff(s, e) + 1) };
}

const has = v => Array.isArray(v) ? v.length > 0 : String(v || '').trim().length > 0;
const validEmail = v => /^[^\s@]+@[^\s@]+\.[^\s@]{2,}$/.test(String(v || '').trim());
const uploaded = list => list.filter(f => f.status === 'done');
const themeOf = f => THEMES.find(t => t.id === f.theme);

// Required answers per section: [fieldKey, label, isComplete]
function sectionItems(id, f = state.form) {
  switch (id) {
    case 'details': return [
      ['sector', 'Sector', has(f.sector)], ['serviceLine', 'Service line', has(f.serviceLine)],
      ['submittedBy', 'Content submitted by', has(f.submittedBy)], ['email', "Submitter's email ID", validEmail(f.email)],
      ['owner', 'Content owner / primary contact', has(f.owner)]];
    case 'story': return [
      ['theme', 'Theme', has(f.theme)], ['market', 'Market', has(f.market)], ['title', 'Content title', has(f.title)],
      ['contentType', 'Content type', has(f.contentType)], ['summary', 'Content summary', has(f.summary)],
      ['highlights', 'Key highlights / takeaways', has(f.highlights)]];
    case 'impact': return [
      ['clientContext', 'Client context', has(f.clientContext)], ['contribution', "FNC India's unique contribution", has(f.contribution)],
      ['impact', 'Key business impact', has(f.impact)], ['people', 'People / teams involved', has(f.people)]];
    case 'assets': return [['assets', 'At least one visual uploaded to SharePoint', uploaded(f.assets).length > 0]];
    case 'people': {
      const items = [['featured', 'Client or IBM market leader featured?', has(f.featured)]];
      if (f.featured === 'yes') items.push(['fpName', 'Featured person: name', has(f.fpName)], ['fpRole', 'Featured person: designation', has(f.fpRole)]);
      return items;
    }
    case 'approval': {
      const items = [['reviewed', 'Lead review status', has(f.reviewed)]];
      if (f.reviewed !== 'none') items.push(['approver', "Approver's name and designation", has(f.approver)]);
      items.push(['cleared', 'Publication clearance', has(f.cleared)]);
      return items;
    }
    default: return [];
  }
}
function sectionStat(id, f = state.form) {
  const items = sectionItems(id, f), done = items.filter(i => i[2]).length;
  return { items, done, total: items.length, complete: done === items.length };
}
function completion(f = state.form) {
  let done = 0, total = 0;
  SECTIONS.forEach(s => { const st = sectionStat(s.id, f); done += st.done; total += st.total; });
  return { done, total, pct: Math.round((done / total) * 100), complete: done === total };
}
const titleLen = f => f.title.trim().length;
const inSweetSpot = f => titleLen(f) >= 60 && titleLen(f) <= 80;

// The one label for 'go to my story', used by the app bar and every button, so they can never disagree.
const storyLabel = () => state.submitted ? 'View your submission' : draftStarted() ? 'Continue your story' : 'Start your story';
const draftStarted = () => completion().done > 0 || has(state.form.fullContent);

function board() {
  const rows = SECTORS.map(sector => ({
    sector,
    stories: Number(summaryData.sectors[sector]) || 0,
    pending: 0,
    mine: false,
  }));
  // Optimistically include the user's own just-submitted story if summary.json hasn't refreshed yet
  if (state.submitted && state.form.sector) {
    const syncMs = summaryData.updatedAt ? Date.parse(summaryData.updatedAt) : 0;
    if (!syncMs || (state.submitted.ts && syncMs < state.submitted.ts)) {
      const subRow = rows.find(x => x.sector === state.form.sector);
      if (subRow) subRow.stories += 1;
    }
  }
  const mine = rows.find(r => r.sector === state.form.sector);
  if (mine) { mine.mine = true; mine.pending = !state.submitted && draftStarted() ? 1 : 0; }
  rows.sort((a, b) => a.sector.localeCompare(b.sector));   // alphabetical on purpose: this is not a ranking
  return rows;
}

/* 5. UI services =========================================================== */

function toast({ kind = 'info', title, sub, timeout = 5200 }) {
  const el = document.createElement('div');
  {
    el.className = `toast toast--${kind}`;
    el.innerHTML = `<span class="toast__icon">${stIcon(kind === 'success' ? 'ok' : kind === 'error' ? 'err' : kind === 'warning' ? 'warn' : 'current', 20)}</span>
      <div class="toast__body"><div class="toast__title">${esc(title)}</div>${sub ? `<div class="toast__sub">${esc(sub)}</div>` : ''}</div>`;
  }
  el.insertAdjacentHTML('beforeend', `<button class="toast__x" aria-label="Dismiss notification">${icon('close', 16)}</button>`);
  const close = () => { if (!el.isConnected) return; el.classList.add('is-leaving'); setTimeout(() => el.remove(), 180); };
  el.querySelector('.toast__x').addEventListener('click', close);
  $('#toasts').prepend(el);
  setTimeout(close, timeout);
}

let modalReturn = null;
function openModal({ label, title, body }) {
  modalReturn = document.activeElement;
  $('#modal-root').innerHTML = `<div class="modal" data-action="modal-close" role="presentation">
    <div class="modal__box" role="dialog" aria-modal="true" aria-label="${esc(title)}">
      <div class="modal__head"><div><p class="t-label">${esc(label || '')}</p><h2>${esc(title)}</h2></div>
        <button class="modal__x" data-action="modal-close" aria-label="Close">${icon('close', 20)}</button></div>
      <div class="modal__body">${body}</div></div></div>`;
  $('.modal__x').focus();
}
function closeModal() { $('#modal-root').innerHTML = ''; if (modalReturn && modalReturn.isConnected) modalReturn.focus(); }

function confetti() {
  if (reducedMotion()) return;
  const cv = $('#confetti'), ctx = cv.getContext('2d'), dpr = window.devicePixelRatio || 1;
  const W = cv.width = innerWidth * dpr, H = cv.height = innerHeight * dpr;
  cv.style.display = 'block';
  const colors = ['#0f62fe', '#4589ff', '#a56eff', '#ff7eb6', '#08bdba', '#42be65', '#f1c21b', '#ffffff'];
  const parts = Array.from({ length: 150 }, (_, i) => ({
    x: W * (i % 2 ? .12 : .88) + (Math.random() - .5) * 60, y: H * .42,
    vx: (i % 2 ? 1 : -1) * (3 + Math.random() * 9) * dpr, vy: -(7 + Math.random() * 12) * dpr,
    w: (5 + Math.random() * 7) * dpr, h: (3 + Math.random() * 5) * dpr, r: Math.random() * 6, vr: (Math.random() - .5) * .4,
    c: colors[i % colors.length],
  }));
  const t0 = performance.now();
  (function frame(now) {
    const t = now - t0; ctx.clearRect(0, 0, W, H);
    parts.forEach(p => {
      p.vy += .32 * dpr; p.vx *= .99; p.x += p.vx; p.y += p.vy; p.r += p.vr;
      ctx.save(); ctx.translate(p.x, p.y); ctx.rotate(p.r); ctx.globalAlpha = clamp(1 - (t - 1900) / 900, 0, 1);
      ctx.fillStyle = p.c; ctx.fillRect(-p.w / 2, -p.h / 2, p.w, p.h); ctx.restore();
    });
    if (t < 2800) requestAnimationFrame(frame); else { ctx.clearRect(0, 0, W, H); cv.style.display = 'none'; }
  })(t0);
}

function countUp(root = document) {
  $$('[data-count]', root).forEach(el => {
    const to = Number(el.dataset.count), from = Number(el.dataset.from || 0);
    if (reducedMotion() || to === from) { el.textContent = num(to); return; }
    const t0 = performance.now(), dur = 900;
    const tick = () => {
      const p = clamp((performance.now() - t0) / dur, 0, 1), e = 1 - Math.pow(1 - p, 3);
      el.textContent = num(Math.round(from + (to - from) * e));
      if (p < 1) setTimeout(tick, 16);
    };
    tick();
  });
}
// Bars are rendered at width 0 and grown on the next frame so the transition plays.
function growBars(root = document) {
  setTimeout(() => $$('[data-w]', root).forEach(el => { el.style.width = el.dataset.w + '%'; }), 30);
  setTimeout(() => $$('[data-offset]', root).forEach(el => { el.style.strokeDashoffset = el.dataset.offset; }), 30);
}

/* 6. Shell ================================================================= */

const NAV = [['overview', 'Overview', null], ['submit', '', null]];
const navLinks = () => NAV.map(([view, label, target]) => {
  const current = !target && ui.view === view;
  return `<a href="#/${view === 'submit' ? 'submit' : ''}" ${target ? `data-action="goto" data-target="${target}"` : ''} ${current ? 'aria-current="page"' : ''}>${view === 'submit' ? storyLabel() : label}</a>`;
}).join('');

function renderHeader() {
  const dark = state.theme === 'g100';
  $('#hdr').innerHTML = `
    <button class="hdr__menu" data-action="menu" aria-label="Open menu" aria-expanded="false">${icon('menu', 20)}</button>
    <a class="hdr__name" href="#/"><span>IBM</span> Yearbook <span class="hdr__edition">FNC India · 2026</span></a>
    <nav class="hdr__nav" aria-label="Primary">${navLinks()}</nav>
    <div class="hdr__global">
      <button class="hdr__action" data-action="theme" aria-label="Switch to ${dark ? 'light' : 'dark'} theme" title="Switch to ${dark ? 'light' : 'dark'} theme">${icon(dark ? 'sun' : 'moon', 20)}</button>
      <button class="hdr__action" aria-label="Account" title="Account">${icon('user', 20)}</button>
    </div>`;
}
function toggleMenu(open) {
  const sn = $('#sidenav'), btn = $('.hdr__menu');
  const show = open ?? sn.hidden;
  sn.hidden = !show; btn.setAttribute('aria-expanded', String(show));
  btn.innerHTML = icon(show ? 'close' : 'menu', 20);
  if (show) sn.innerHTML = `<nav class="sidenav__panel" aria-label="Primary">${navLinks()}</nav>`;
}

/* 7. Overview view ========================================================= */

// Shell shared by both hero states: flowing background, dot field, copy on the left, the 2026 piece on the right.
const heroShell = (copy, caption) => `<section class="hero"><div class="hero__glow" aria-hidden="true"><i></i><i></i><i></i><i></i><i></i><i></i></div><canvas class="hero__flow" aria-hidden="true"></canvas><canvas class="hero__dots" aria-hidden="true"></canvas><div class="grid">
    <div class="hero__copy">${copy}</div>
    <figure class="hero__art">${HeroFx()}<figcaption class="t-label">${caption}</figcaption></figure>
    ${WindowBand()}
  </div></section>`;

// After submitting: the hero confirms it. There is no way back into the form from here.
function SuccessHero() {
  const sb = state.submitted, f = state.form, t = themeOf(f), first = f.submittedBy.trim().split(/\s+/)[0];
  return heroShell(`
      <svg class="hero__check" viewBox="0 0 72 72" fill="none" stroke="currentColor" stroke-width="3" aria-hidden="true"><circle cx="36" cy="36" r="32"/><path d="M22 37l10 10 18-21"/></svg>
      <p class="eyebrow">Submitted ${fmtDate(parseDate(sb.at), true)} · Reference ${esc(sb.id)}</p>
      <h1 class="hero__title" id="hero-title" tabindex="-1">Your story is<br><span class="grad-text">in the book.</span></h1>
      <p class="hero__lede">${first ? `Thank you, ${esc(first)}. ` : 'Thank you. '}“${esc(f.title)}” is with the yearbook team${t ? `, under ${esc(t.name)}` : ''}, with ${sb.assets} ${sb.assets === 1 ? 'visual' : 'visuals'} filed in SharePoint. ${sb.pending ? 'It is marked as awaiting lead approval. ' : ''}There is nothing more you need to do for now.</p>
      <div class="hero__cta">
        <a class="btn btn--primary" href="#/submit">View your submission${icon('arrowRight', 16, 'icon--fwd')}</a>
        ${SHOW_TIMELINE ? `<button class="btn btn--tertiary" data-action="goto" data-target="timeline">See what happens next${icon('calendar', 16)}</button>` : ''}
      </div>`,
    '<b>All six</b> sections are in. Each card shows what was submitted.');
}

function Hero() {
  if (state.submitted) return SuccessHero();
  const c = completion(), started = draftStarted();
  const first = state.form.submittedBy.trim().split(/\s+/)[0];
  const cta = storyLabel();
  return heroShell(`
      <p class="eyebrow">${first ? `Welcome back, ${esc(first)} · ` : ''}${EDITION}</p>
      <h1 class="hero__title">Every team has a story.<br><span class="grad-text">Yours belongs in the book.</span></h1>
      <p class="hero__lede">${started
        ? `Your draft is ${c.pct}% complete. Everything entered so far is saved, ready whenever you return.`
        : 'The yearbook brings together the wins, milestones and people that defined each sector this year, and we would be glad to include yours. A draft can be saved and resumed at any time.'}</p>
      <div class="hero__cta">
        <a class="btn btn--primary" href="#/submit">${cta}${icon('arrowRight', 16, 'icon--fwd')}</a>
        ${SHOW_TIMELINE ? `<button class="btn btn--tertiary" data-action="goto" data-target="timeline">See what is due${icon('calendar', 16)}</button>` : ''}
      </div>
`,
    `<b>${SECTIONS.filter(x => sectionStat(x.id).complete).length} of ${SECTIONS.length}</b> sections complete. Each card opens its section.`);
}

/* Hero motion piece ---------------------------------------------------------
   A stacked "2026" with six story cards in a tilted 3D orbit around it. Cards
   pass behind and in front of the numerals, a particle vortex shares the same
   projection, and the whole scene leans with the pointer. Each card is one form
   section: it carries the contributor's own content once entered (name, title,
   quote, uploaded photo), gets a tick when the section is complete, and opens
   that section on click. Markup here; motion in initHeroFx().               */
function HeroFx() {
  const f = state.form, t = themeOf(f);
  const up = uploaded(f.assets), cover = up.find(a => a.thumb);
  const initials = f.submittedBy.trim().split(/\s+/).filter(Boolean).map(w => w[0]).slice(0, 2).join('').toUpperCase();
  const cleared = f.reviewed === 'approved' && ['yes', 'na'].includes(f.cleared);
  const sealText = cleared ? 'CLEARED FOR PRINT' : 'AWAITING SIGN-OFF';
  const clip = (s, n) => s.length > n ? s.slice(0, n).trim() + '…' : s;
  const face = {
    assets: `<span class="fxc__photo" ${cover ? `style="background-image:url(${cover.thumb})"` : ''}>${cover ? '' : '<span class="fxc__sun"></span><span class="fxc__hill"></span><span class="fxc__hill fxc__hill--2"></span>'}</span>
      <span class="fxc__cap">${up.length ? `${up.length} in SharePoint` : 'Photos + video'}</span>`,
    story: `<span class="fxc__tag">${esc(t ? t.name : 'Your story')}</span><b>${esc(has(f.title) ? clip(f.title, 70) : 'A headline that makes them read on')}</b><span class="fxc__lines"><i></i><i></i><i></i><i></i></span>`,
    people: `<span class="fxc__q">“</span><b>${esc(has(f.fpQuote) ? clip(f.fpQuote, 80) : 'In their words: what this work meant.')}</b><i>${esc(has(f.fpName) ? f.fpName : 'Featured voice')}</i>`,
    details: `<span class="fxc__hole"></span><span class="fxc__avatar">${initials ? esc(initials) : picto('details', 28)}</span><b>${esc(has(f.submittedBy) ? f.submittedBy : 'Your name here')}</b><i>${esc(has(f.sector) ? f.sector : 'Sector · Service line')}</i><span class="fxc__code"></span>`,
    impact: `<span class="fxc__k">Impact</span><b>${esc(has(f.impact) ? clip(f.impact, 48) : 'Outcomes that moved the needle')}</b><span class="fxc__bars"><i></i><i></i><i></i><i></i><i></i></span>`,
    approval: `<svg class="fxc__seal" viewBox="0 0 100 100" aria-hidden="true"><defs><path id="fx-arc" d="M14 50a36 36 0 1 1 72 0a36 36 0 1 1-72 0"/></defs>
        <circle cx="50" cy="50" r="47" ${cleared ? '' : 'stroke-dasharray="3 4"'}/><circle cx="50" cy="50" r="25"/>
        <g class="fxc__spin"><text><textPath href="#fx-arc" textLength="222">${sealText} · ${sealText} · </textPath></text></g>
        ${cleared ? '<path class="fxc__tick" d="M38 51l8 8 16-18"/>' : '<path class="fxc__wait" d="M42 50h.1M50 50h.1M58 50h.1"/>'}</svg><i>Lead sign-off</i>`,
  };
  const order = ['assets', 'story', 'people', 'details', 'impact', 'approval'];
  return `<div class="fx" id="fx">
    <div class="fx__year" aria-hidden="true">
      <span class="fx__kicker">FNC India · Yearbook</span>
      <div class="fx__digits"><span class="fx__solid">20<br>26</span></div>
    </div>
    ${order.map(id => { const i = SECTIONS.findIndex(s => s.id === id), s = SECTIONS[i], st = sectionStat(id);
      return `<button class="fx__card ${st.complete ? 'is-done' : ''}" data-action="step" data-step="${i}" aria-label="${esc(s.title)}: ${st.complete ? 'complete' : `${st.done} of ${st.total} answered`}">
        <span class="fxc fxc--${id}">${face[id]}</span>
        ${st.complete ? `<span class="fxc__check">${icon('checkmark', 14)}</span>` : ''}
        <span class="fxc__tip">${esc(s.title)} · ${st.complete ? 'complete' : `${st.done} of ${st.total}`}</span></button>`; }).join('')}
  </div>`;
}

let fxStop = null;
function initHeroFx() {
  if (fxStop) { fxStop(true); fxStop = null; }   // same canvases (theme switch): keep the GL context
  const root = $('#fx'); if (!root) return;
  const cards = $$('.fx__card', root);
  const TAU = Math.PI * 2, still = reducedMotion(), dpr = Math.min(2, window.devicePixelRatio || 1);
  const light = state.theme === 'white';
  const ink = light ? '22,22,22' : '255,255,255';
  let W = 0, raf = 0, alive = true, visible = true, last = performance.now(), born = last;
  let spin = .9, speed = 1, target = 1, px = 0, py = 0, tx = 0, ty = 0;
  const size = () => { W = root.clientWidth; };

  // Dot field behind the whole hero. Dots within reach of the cursor light up,
  // grow, and lean toward it; everything else is drawn in one cheap pass.
  const hero = root.closest('.hero') || root, dots = $('.hero__dots', hero), dc = dots && dots.getContext('2d');
  const GAP = 26, REACH = 150;
  let HW = 0, HH = 0, mx = -9999, my = -9999, tmx = -9999, tmy = -9999, heat = 0, heatT = 0, dotsDirty = true;
  const sizeDots = () => { if (!dots) return; HW = hero.clientWidth; HH = hero.clientHeight; dots.width = Math.round(HW * dpr); dots.height = Math.round(HH * dpr); dotsDirty = true; };
  // Flowing light ribbons behind everything (WebGL fragment shader, drawn at half
  // resolution because the content is soft). Each ribbon is a band with a crisp
  // upper edge and a long falloff below it; four of them, slowly warped by noise,
  // fold over one another like silk. Without WebGL the CSS colour blobs stay.
  const flow = $('.hero__flow', hero);
  let gl = null, uT = null, uRes = null;
  function initFlow() {
    if (!flow) return;
    try {
      gl = flow.getContext('webgl', { alpha: true, premultipliedAlpha: true, antialias: false });
      if (!gl) return;
      const VS = 'attribute vec2 p; void main(){ gl_Position = vec4(p, 0., 1.); }';
      const FS = `precision highp float;
uniform vec2 uRes; uniform float uT; uniform float uLight;
float hash(vec2 p){ return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453); }
float noise(vec2 p){ vec2 i = floor(p), f = fract(p); f = f*f*(3.-2.*f);
  return mix(mix(hash(i), hash(i+vec2(1.,0.)), f.x), mix(hash(i+vec2(0.,1.)), hash(i+vec2(1.,1.)), f.x), f.y); }
vec3 pal(float k){ k = fract(k)*4.;
  vec3 a = vec3(.30,.42,1.), b = vec3(.56,.34,1.), c = vec3(.16,.70,.96), d = vec3(.96,.36,.72);
  if (k < 1.) return mix(a, b, smoothstep(0., 1., k));
  if (k < 2.) return mix(b, c, smoothstep(0., 1., k-1.));
  if (k < 3.) return mix(c, d, smoothstep(0., 1., k-2.));
  return mix(d, a, smoothstep(0., 1., k-3.)); }
void main(){
  vec2 uv = gl_FragCoord.xy / uRes; uv.y = 1. - uv.y;
  float x = uv.x * max(uRes.x / uRes.y, .9), t = uT;
  float n1 = noise(vec2(x, uv.y)*1.5 + vec2(t*.05, -t*.03));
  float n2 = noise(vec2(x, uv.y)*3.2 + vec2(-t*.04, t*.06) + n1);
  float y = uv.y + (n1-.5)*.17 + (n2-.5)*.07;
  vec3 col = vec3(0.); float A = 0., W = 0.;
  for (int i = 0; i < 4; i++) {
    float fi = float(i);
    float c = mix(.76, .46, smoothstep(.1, 1., uv.x)) + fi*.085 - .05
            + .10*sin(x*(1.3+fi*.35) + t*(.21+fi*.05) + fi*1.9) + .05*sin(x*(3.1+fi*.6) - t*(.29+fi*.04) + fi*4.2);
    float d = y - c;
    float w = d < 0. ? .016 + .016*(.5+.5*sin(x*2. + t*.3 + fi*2.)) : .17 + .11*(.5+.5*sin(x*1.4 - t*.2 + fi));
    float I = exp(-(d*d)/(w*w));
    I *= .5 + .5*noise(vec2(x*2.2 + t*.12 + fi*7., y*9. - t*.08));
    float g = .5 - fi*.07;
    col += pal(.1 + fi*.16 + x*.09 + n1*.32 + t*.012) * I * g; A += I * g; W += I;
  }
  float dither = (hash(gl_FragCoord.xy + t) - .5) / 128.;
  if (uLight > .5) {
    vec3 k = pow(col / max(A, .001), vec3(1.7));
    float a = clamp(A*.46, 0., .6);
    gl_FragColor = vec4((k + dither) * a, a);
  } else {
    vec3 rgb = 1. - exp(-col*1.15) + dither;
    float a = clamp(max(rgb.r, max(rgb.g, rgb.b)), 0., 1.);
    gl_FragColor = vec4(min(rgb, vec3(a)), a);
  }
}`;
      const mk = (type, src) => { const sh = gl.createShader(type); gl.shaderSource(sh, src); gl.compileShader(sh); if (!gl.getShaderParameter(sh, gl.COMPILE_STATUS)) throw new Error(gl.getShaderInfoLog(sh)); return sh; };
      const prog = gl.createProgram(); gl.attachShader(prog, mk(gl.VERTEX_SHADER, VS)); gl.attachShader(prog, mk(gl.FRAGMENT_SHADER, FS)); gl.linkProgram(prog);
      if (!gl.getProgramParameter(prog, gl.LINK_STATUS)) throw new Error(gl.getProgramInfoLog(prog));
      gl.useProgram(prog);
      gl.bindBuffer(gl.ARRAY_BUFFER, gl.createBuffer()); gl.bufferData(gl.ARRAY_BUFFER, new Float32Array([-1, -1, 3, -1, -1, 3]), gl.STATIC_DRAW);
      const loc = gl.getAttribLocation(prog, 'p'); gl.enableVertexAttribArray(loc); gl.vertexAttribPointer(loc, 2, gl.FLOAT, false, 0, 0);
      uT = gl.getUniformLocation(prog, 'uT'); uRes = gl.getUniformLocation(prog, 'uRes');
      gl.uniform1f(gl.getUniformLocation(prog, 'uLight'), light ? 1 : 0);
      hero.classList.add('has-flow');
    } catch (err) { gl = null; hero.classList.remove('has-flow'); if (window.console) console.warn('Hero flow shader unavailable, using CSS fallback.', err); }
  }
  const sizeFlow = () => { if (!gl) return; const w = Math.max(2, Math.round(hero.clientWidth * .5)), h = Math.max(2, Math.round(hero.clientHeight * .5)); flow.width = w; flow.height = h; gl.viewport(0, 0, w, h); gl.uniform2f(uRes, w, h); };
  const drawFlow = now => { if (!gl) return; gl.uniform1f(uT, (now - born) / 1000 + 40); gl.drawArrays(gl.TRIANGLES, 0, 3); };

  function drawDots() {
    if (!dc || !HW) return;
    mx += (tmx - mx) * .2; my += (tmy - my) * .2; heat += (heatT - heat) * .1;
    const moving = Math.abs(tmx - mx) + Math.abs(tmy - my) > .05 || Math.abs(heatT - heat) > .004;
    if (!moving && !dotsDirty) return;
    dotsDirty = false;
    dc.setTransform(dpr, 0, 0, dpr, 0, 0); dc.clearRect(0, 0, HW, HH);
    const near = [], x0 = (HW % GAP) / 2 + GAP / 2, y0 = (HH % GAP) / 2 + GAP / 2, live = heat > .01;
    dc.fillStyle = `rgba(${ink},${light ? .2 : .14})`; dc.beginPath();
    for (let y = y0; y < HH; y += GAP) for (let x = x0; x < HW; x += GAP) {
      const dx = mx - x, dy = my - y, d2 = dx * dx + dy * dy;
      if (live && d2 < REACH * REACH) near.push(x, y, dx, dy, Math.sqrt(d2)); else dc.rect(x - .75, y - .75, 1.5, 1.5);
    }
    dc.fill();
    for (let i = 0; i < near.length; i += 5) {
      const d = near[i + 4], e = 1 - d / REACH, q = e * e * heat;           // 0 at the edge of reach, 1 under the cursor
      const pull = q * .2;                                                // lean toward the pointer
      dc.fillStyle = `rgba(${ink},${(.16 + q * .3).toFixed(3)})`;                 // neutral highlight: same ink, just brighter
      dc.beginPath(); dc.arc(near[i] + near[i + 2] * pull, near[i + 1] + near[i + 3] * pull, .75 + q * .85, 0, TAU); dc.fill();
    }
  }

  function draw(now) {
    raf = 0;
    if (!alive || !W) return;
    drawFlow(now); drawDots();
    const dt = Math.min(.05, (now - last) / 1000); last = now;
    const intro = still ? 1 : 1 - Math.pow(1 - clamp((now - born) / 1700, 0, 1), 4);
    speed += (target - speed) * .08; spin += dt * speed * .22;
    px += (tx - px) * .07; py += (ty - py) * .07;
    root.style.setProperty('--px', px.toFixed(3)); root.style.setProperty('--py', py.toFixed(3));

    // Orbit plane: tipped toward the viewer, rolled a little, both nudged by the pointer.
    const phi = (32 + py * 9) * Math.PI / 180, psi = (-13 + px * 7) * Math.PI / 180;
    const sp = Math.sin(phi), cp = Math.cos(phi), ss = Math.sin(psi), cs = Math.cos(psi), F = W * 2.1, c0 = W / 2;
    const P = (x, y, z) => { const y1 = y * cp + z * sp, z1 = z * cp - y * sp, k = F / (F - z1); return [c0 + (x * cs - y1 * ss) * k, c0 + (x * ss + y1 * cs) * k, z1, k]; };
    const R = W * .42 * (1 + (1 - intro) * .9);

    // cards: projected by hand so depth order, scale, blur and facing are all ours
    const n = cards.length;
    cards.forEach((el, i) => {
      const a = spin + i * TAU / n + (1 - intro) * 2.4, bob = Math.sin(now * .0011 + i * 1.9) * W * .014;
      const [x, y, z, k] = P(R * Math.cos(a), bob, R * Math.sin(a)), d = z / R;
      const ry = Math.cos(a) * -28, rz = psi * 28 + Math.sin(now * .0008 + i * 2.1) * 3;
      el.style.transform = `translate3d(${(x - c0).toFixed(1)}px,${(y - c0).toFixed(1)}px,0) scale(${k.toFixed(3)}) perspective(${Math.round(W * 1.5)}px) rotateY(${ry.toFixed(1)}deg) rotateZ(${rz.toFixed(1)}deg)`;
      el.style.zIndex = z < 0 ? 2 : 6 + Math.round(d * 10);
      el.style.opacity = (intro * (z < 0 ? .5 + (1 + d) * .4 : 1)).toFixed(2);
      el.style.filter = d < -.35 ? `blur(${((-d - .35) * 2.4).toFixed(1)}px) saturate(.75)` : '';
    });
    if (!still && visible) raf = requestAnimationFrame(draw);
  }
  const kick = () => { if (alive && !raf) { last = performance.now(); raf = requestAnimationFrame(draw); } };

  hero.addEventListener('pointermove', e => {
    const r = root.getBoundingClientRect(), h = hero.getBoundingClientRect();
    tx = clamp((e.clientX - (r.left + r.width / 2)) / r.width, -1, 1); ty = clamp((e.clientY - (r.top + r.height / 2)) / r.height, -1, 1);
    tmx = e.clientX - h.left; tmy = e.clientY - h.top; heatT = 1;
    if (mx < -9000) { mx = tmx; my = tmy; }
    if (still) { mx = tmx; my = tmy; heat = 1; dotsDirty = true; drawDots(); }
  });
  hero.addEventListener('pointerleave', () => { tx = ty = 0; heatT = 0; if (still) { heat = 0; dotsDirty = true; drawDots(); } });
  root.addEventListener('pointerover', e => { if (e.target.closest('.fx__card')) target = .05; });
  root.addEventListener('pointerout', e => { if (e.target.closest('.fx__card')) target = 1; });
  root.addEventListener('focusin', () => { target = .05; });
  root.addEventListener('focusout', () => { target = 1; });
  const ro = 'ResizeObserver' in window ? new ResizeObserver(() => { size(); sizeDots(); sizeFlow(); kick(); }) : null;
  if (ro) { ro.observe(root); ro.observe(hero); }
  const io = 'IntersectionObserver' in window ? new IntersectionObserver(es => { visible = es[0].isIntersecting; if (visible) kick(); }) : null;
  if (io) io.observe(hero);
  initFlow(); size(); sizeDots(); sizeFlow(); kick();
  fxStop = keep => { alive = false; cancelAnimationFrame(raf); if (ro) ro.disconnect(); if (io) io.disconnect(); if (gl && !keep) { const x = gl.getExtension('WEBGL_lose_context'); if (x) x.loseContext(); } };
}

function WindowBand() {
  const w = windowPhase(), t = today();
  if (state.submitted) {
    const from = parseDate(state.submitted.at), pub = parseDate(TIMELINE[9].end), left = Math.max(0, dayDiff(t, pub));
    const done = clamp(dayDiff(from, t) / Math.max(1, dayDiff(from, pub)), 0, 1);
    return `<aside class="wband" aria-label="Your submission">
      <div class="wband__count"><p class="eyebrow">Your submission</p><div class="wband__num"><b class="is-text">Received</b></div></div>
      <div class="wline" style="--p:${done.toFixed(4)}">
        <div class="wline__head"><strong>Road to publication</strong><span>${left === 0 ? 'Publishing today' : `${left} ${left === 1 ? 'day' : 'days'} to go`}</span></div>
        <div class="wline__rail" role="img" aria-label="From your submission on ${fmtDate(from)} to publication on ${fmtDate(pub, true)}"><i></i><b></b></div>
        <div class="wline__ends"><span>Submitted ${fmtDate(from)}</span><span>Publishes ${fmtDate(pub, true)}</span></div>
      </div>
    </aside>`;
  }
  const s = parseDate(WINDOW.start), e = parseDate(WINDOW.end);
  let label, big, unit;
  if (w.phase === 'before') { label = 'Submissions open in'; big = w.days; unit = w.days === 1 ? 'day' : 'days'; }
  else if (w.phase === 'open') { label = w.days === 0 ? 'Submissions close' : 'Time left to submit'; big = w.days === 0 ? 'Today' : w.days; unit = w.days === 0 ? '' : w.days === 1 ? 'day left' : 'days left'; }
  else { label = 'Submission window'; big = 'Closed'; unit = ''; }
  const isNum = typeof big === 'number';
  const n = dayDiff(s, e) + 1, idx = dayDiff(s, t);
  const p = w.phase === 'before' ? 0 : w.phase === 'after' ? 1 : idx / (n - 1);
  return `<aside class="wband" aria-label="Submission window">
    <div class="wband__count"><p class="eyebrow">${label}</p>
      <div class="wband__num"><b ${isNum ? `data-count="${big}"` : 'class="is-text"'}>${isNum ? 0 : big}</b><span>${unit}</span></div></div>
    <div class="wline" style="--p:${p.toFixed(4)}">
      <div class="wline__head"><strong>Content submission</strong><span>${w.phase === 'open' ? `Day ${idx + 1} of ${n}` : w.phase === 'before' ? 'Not open yet' : 'Closed'}</span></div>
      <div class="wline__rail" role="img" aria-label="Content submission runs ${fmtDate(s)} to ${fmtDate(e, true)}"><i></i>${w.phase === 'open' ? '<b></b>' : ''}</div>
      <div class="wline__ends"><span>${fmtDate(s)}</span><span>${fmtDate(e, true)}</span></div>
    </div>
  </aside>`;
}

function Timeline() {
  const sel = TIMELINE.find(m => m.id === ui.milestone) || nextMilestone();
  ui.milestone = sel.id;
  const doneCount = TIMELINE.filter(m => mStatus(m) === 'done').length;
  return `<section class="sec" id="timeline"><div class="grid">
    <div class="sec-head"><div><h2>Road to publication</h2><p>${doneCount} of ${TIMELINE.length} milestones complete · Nov 2026 to Jan 2027</p></div>
      <div class="tl__step" role="group" aria-label="Browse milestones">
        <button class="btn btn--icon" data-action="milestone-step" data-dir="-1" aria-label="Previous milestone">${icon('arrowLeft', 16)}</button>
        <span class="mono" id="tl-count" aria-live="polite">${String(sel.id).padStart(2, '0')} / ${String(TIMELINE.length).padStart(2, '0')}</span>
        <button class="btn btn--icon" data-action="milestone-step" data-dir="1" aria-label="Next milestone">${icon('arrowRight', 16)}</button>
      </div></div>
    <div class="tl"><div class="tlc ${TIMELINE.indexOf(sel) === 0 ? 'is-start' : ''} ${TIMELINE.indexOf(sel) === TIMELINE.length - 1 ? 'is-end' : ''}" id="tlc" style="--i:${TIMELINE.indexOf(sel)};--n:${TIMELINE.length}"><div class="tlc__track">
      ${TIMELINE.map(m => `<div class="tlc__card ${m.id === sel.id ? 'is-active' : ''}" data-action="milestone-go" data-id="${m.id}"><div class="tlc__inner" ${m.id === sel.id ? '' : 'inert'}>${TimelineDetail(m)}</div></div>`).join('')}
    </div></div></div>
  </div></section>`;
}
// Slide the carousel to a milestone. Only the centred card is interactive; the rest are inert previews.
function goMilestone(id) {
  const i = TIMELINE.findIndex(m => m.id === id), box = $('#tlc');
  if (i < 0 || !box) return;
  ui.milestone = id;
  box.style.setProperty('--i', i);
  box.classList.toggle('is-start', i === 0); box.classList.toggle('is-end', i === TIMELINE.length - 1);
  $$('.tlc__card', box).forEach((card, k) => { card.classList.toggle('is-active', k === i); card.firstElementChild.toggleAttribute('inert', k !== i); });
  $('#tl-count').textContent = `${String(id).padStart(2, '0')} / ${String(TIMELINE.length).padStart(2, '0')}`;
}

function TimelineDetail(m) {
  const st = mStatus(m), w = windowPhase();
  const tag = st === 'done' ? '<span class="tag tag--green">Complete</span>' : st === 'current' ? '<span class="tag tag--blue">In progress</span>' : '<span class="tag">Upcoming</span>';
  const until = st === 'upcoming' ? dayDiff(today(), parseDate(m.start)) : null;
  let cta = '';
  if (m.flag === 'action' && w.phase !== 'after') cta = `<a class="btn btn--primary btn--md" href="#/submit">${storyLabel()}${icon('arrowRight', 16, 'icon--fwd')}</a>`;
  return `<div class="tl__detail tone-${m.tone}">
    <div><div class="tl__picto">${picto(M_PICTO[m.id], 64, { grad: m.tone })}</div><p class="tl__when">${esc(m.label).replace(/ – /, "\u00a0– ").replace(/(\d|By) (?=[A-Z\d])/g, "$1\u00a0")}</p><p style="margin-top:.5rem">${tag}</p>${until !== null ? `<p class="t-label" style="margin-top:.5rem">Starts in ${until} ${until === 1 ? 'day' : 'days'}</p>` : ''}</div>
    <div class="tl__what"><h3>${esc(m.title)}</h3><p>${esc(m.you)}</p>${m.id === 7 ? '<p class="t-label" style="margin-top:.75rem">Comments are captured and tracked.</p>' : ''}</div>
    <dl class="tl__who"><dt>Led by</dt><dd>${esc(m.owner)}</dd>
      <dt>Your part</dt><dd>${m.flag === 'action' ? 'Submit your story' : m.flag === 'maybe' ? 'Respond if asked for edits' : 'Nothing needed'}</dd>${cta}</dl>
  </div>`;
}

// Section icons for the 'Your story' tile. Drawn in the pictogram style (32-unit grid, thin line), but each one
// is built from separate parts so it can have its own hover animation (styles: section 34 of styles.css).
// 'acc' marks the parts that take the icon's accent colour on hover.
const SECTION_ICONS = {
  // ring draws round, the figure gives a small nod
  details: `<circle class="ring acc" cx="16" cy="16" r="15" pathLength="1"/><circle class="head" cx="16" cy="12.4" r="4.9"/><path class="body" d="M6.6 27.4c.7-5 4.6-8.8 9.4-8.8s8.7 3.8 9.4 8.8"/>`,
  // paper feeds up, two lines get typed, keys tap in turn
  story: `<g class="paper"><path d="M9 14V4.5h14V14"/><path class="ln ln1 acc" d="M11.6 7.6h8.8" pathLength="1"/><path class="ln ln2 acc" d="M11.6 10.6h5.8" pathLength="1"/></g>
    <path d="M3 14h26M3 12.4v3.2M29 12.4v3.2M5.6 14v12.6A3.4 3.4 0 0 0 9 30h14a3.4 3.4 0 0 0 3.4-3.4V14"/>
    <circle class="key" cx="10.2" cy="20" r="1.15"/><circle class="key" cx="14.1" cy="20" r="1.15"/><circle class="key" cx="17.9" cy="20" r="1.15"/><circle class="key" cx="21.8" cy="20" r="1.15"/><path class="key" d="M11 25.4h10"/>`,
  // three plants grow up from the ground, shortest first
  impact: `<path d="M3 29.5h26"/>` + [[8, 7.5], [16, 13], [24, 19]].map(([x, h], i) => { const y = 29.5 - h;
    return `<g class="plant p${i}"><path d="M${x} 29.5V${y}"/><path class="acc" d="M${x} ${y + 3.7}q-3.5-.2-3.7-3.7 3.5.2 3.7 3.7zM${x} ${y + 3.7}q3.5-.2 3.7-3.7-3.5.2-3.7 3.7z"/></g>`; }).join(''),
  // shutter snaps: the iris closes and reopens, the flash fires
  assets: `<path d="M3 8.5h26v20H3zM8 8.5V5.2h7v3.3"/><circle class="lens" cx="16" cy="18.5" r="5.8"/><circle class="iris acc" cx="16" cy="18.5" r="2.6"/>
    <path class="flash acc" d="M22.6 12.2h3.6"/><path class="ray acc" d="M27.4 5.6l1.9-1.9M24 4.2V1.6M30 8.4h1.6"/>`,
  // two speech bubbles pop up one after the other
  people: `<circle cx="12" cy="19.6" r="3.5"/><path d="M4.6 30.4c.4-3.9 3.5-6.5 7.4-6.5s7 2.6 7.4 6.5"/>
    <g class="bub bubA"><path d="M2.6 3.4h10.2v7.4H8.4l-2.4 2.5v-2.5H2.6z"/><path class="acc" d="M5.9 8.8l1.8-3.6 1.8 3.6M6.6 7.5h2.2"/></g>
    <g class="bub bubB"><path d="M16.4 1.8h13v9.6h-7.2l-2.9 3v-3h-2.9z"/><path class="acc" d="M19.4 5.2h7M19.4 8.2h4.4"/></g>`,
  // the three boxes get ticked, top to bottom
  approval: `<path d="M5 5h22v25.4H5zM11.4 5V2.6h9.2V5"/>` + [9.4, 15.6, 21.8].map((y, i) =>
    `<path d="M8.6 ${y}h3.6v3.6H8.6zM15.2 ${(y + 1.8).toFixed(1)}h8.6"/><path class="tick t${i}" d="M9.3 ${(y + 1.9).toFixed(1)}l1 1 1.7-2.1" pathLength="1"/>`).join(''),
  // check & submit: the paper plane lifts off and leaves two trails
  review: `<g class="plane"><path d="M3.6 14.6 28.6 3.4 20.4 28.2l-5-9.2z"/><path class="acc" d="M15.4 19 28.6 3.4"/></g>
    <path class="trail t0 acc" d="M10.6 21.4 4.4 24.2" pathLength="1"/><path class="trail t1 acc" d="M13 25.4 8 28.6" pathLength="1"/>`,
};
// Theme icons, same family: used on the four theme tiles of 'Your story'. The accent follows the theme's tone.
const gearTeeth = () => { const P = (r, a) => { const t = a * Math.PI / 180; return `${(16 + r * Math.sin(t)).toFixed(2)} ${(16 - r * Math.cos(t)).toFixed(2)}`; };
  return Array.from({ length: 8 }, (_, k) => { const a = k * 45; return `M${P(9.6, a - 12)}L${P(13.4, a - 8.5)}L${P(13.4, a + 8.5)}L${P(9.6, a + 12)}`; }).join(''); };
Object.assign(SECTION_ICONS, {
  // the gear turns one tooth, the brackets open around the slash
  eng: `<g class="gear"><circle cx="16" cy="16" r="9.6"/><path d="${gearTeeth()}"/></g>
    <path class="br bl acc" d="M12.4 13.2l-2.8 2.8 2.8 2.8"/><path class="br brr acc" d="M19.6 13.2l2.8 2.8-2.8 2.8"/><path class="sl" d="M17.3 12.6l-2.6 6.8"/>`,
  // the letters are written in, the spark turns and a second one blinks
  ai: `<path d="M20.4 7.4H4.6v20h20V12.6"/><path class="lt l0" d="M9 22.4l3.3-9.6 3.3 9.6M10.3 19h4" pathLength="1"/><path class="lt l1" d="M19.6 12.8v9.6" pathLength="1"/>
    <path class="spark acc" d="M25.6 2.6v7M22.1 6.1h7"/><path class="spark2 acc" d="M29.6 12.4v3M28.1 13.9h3"/>`,
  // the cost line is redrawn falling, the coin flips
  cost: `<path d="M4 3.6v24.8h24.4"/><path class="trend acc" d="M4 11.4l7.2 7.2h5.6l8 7.4" pathLength="1"/><path class="head acc" d="M24.8 21.6V26h-4.4"/>
    <g class="coin"><circle cx="21.6" cy="9" r="5.4"/><path class="acc" d="M21.6 5.8v6.4M23.3 7.6c-.5-.8-3.3-1-3.3.5 0 1.5 3.4.6 3.4 2.2 0 1.4-2.9 1.300-3.5.3"/></g>`,
  // the bulb lights: the idea is drawn in and rays flash out
  work: `<path d="M16 4.4a8.8 8.8 0 0 0-4.8 16.200V24h9.6v-3.400A8.8 8.8 0 0 0 16 4.400z"/><path d="M12.4 27h7.2M13.8 30h4.4"/>
    <path class="idea acc" d="M16 10.200v8.400M16 12c-1.400-2-4.800-1-4.300 1.500-1.600 1-.9 3.500 1 3.500M16 12c1.400-2 4.800-1 4.300 1.500 1.600 1 .9 3.500-1 3.500" pathLength="1"/>
    <path class="beam acc" d="M4.600 13.200H2.200M27.400 13.200h2.400M7.400 5.400L5.700 3.700M24.600 5.400l1.700-1.700M16 2V0"/>`,
});
const SectionIcon = (id, size = 32) => `<svg class="sico sico--${id}" width="${size}" height="${size}" viewBox="0 0 32 32" aria-hidden="true" focusable="false">${SECTION_ICONS[id] || ''}</svg>`;

function ProgressTile() {
  const c = completion(), f = state.form;
  return `<section class="tile ptile wide" id="progress" aria-label="Your story progress">
    <div class="wide__side pside">
      <div>
        <p class="eyebrow">Your story</p>
        <h2 class="pside__title">${has(f.title) ? esc(f.title) : 'Untitled story'}</h2>
        <p class="muted">${state.submitted ? `Submitted ${fmtDate(parseDate(state.submitted.at), true)}` : draftStarted() ? 'Draft in progress. Saves as you go.' : 'Not started yet'}</p>
      </div>
      <div class="pside__meter">
        <div class="pside__pct"><b><span data-count="${c.pct}">0</span>%</b><span>complete</span></div>
        <div class="pside__segs" role="img" aria-label="${c.done} of ${c.total} required answers">${SECTIONS.map((sec, k) => { const st = sectionStat(sec.id);
          return `<i style="--f:${(st.done / st.total).toFixed(3)};--k:${k}"></i>`; }).join('')}</div>
        <p class="t-label">${c.done} of ${c.total} required answers</p>
      </div>
      <a class="btn btn--primary pside__cta" href="#/submit">${storyLabel()}${icon('arrowRight', 16, 'icon--fwd')}</a>
    </div>
    <ul class="slist wide__main">${SECTIONS.map((sec, i) => { const st = sectionStat(sec.id);
      return `<li><button class="slist__row ${st.complete ? 'is-done' : ''}" data-action="step" data-step="${i}">
        <span class="slist__art">${SectionIcon(sec.id, 40)}</span>
        <span class="slist__text"><span class="slist__name">${esc(sec.title)}</span><span class="slist__hint">${PART_HINTS[sec.id]}</span></span>
        <span class="count">${st.complete ? `${stIcon('ok', 14)} Done` : st.done ? `${st.done} of ${st.total}` : 'Not started'}</span>${icon('chevronRight', 16)}</button></li>`; }).join('')}</ul>
  </section>`;
}

// Books on a shelf, drawn in the pictogram style (32-unit grid, 0.8 stroke) but with each book
// as its own group. At rest one book leans; on hover they stand up and line up shortest to tallest.
// x = resting left edge, to = left edge once ordered, w/h = size, lean = resting tilt in degrees.
const LIB_BOOKS = [
  { x: 3,    to: 12.65, w: 4.4, h: 24, lean: 0,   c: 'blue',    d: 60 },
  { x: 8,    to: 23.05, w: 3.6, h: 30, lean: 0,   c: 'purple',  d: 120 },
  { x: 12.4, to: 17.85, w: 4.4, h: 27, lean: 0,   c: 'magenta', d: 0 },
  { x: 23,   to: 5.35,  w: 6.5, h: 23, lean: -15, c: 'cyan',    d: 180 },
];
function LibraryIcon(size = 64) {
  return `<svg class="lib" width="${size}" height="${size}" viewBox="0 0 32 32" fill="none" stroke-width=".8" stroke-linejoin="round" aria-hidden="true" focusable="false">
    <path class="lib__shelf" d="M1 31.4h30"/>
    ${LIB_BOOKS.map(b => { const m = b.w > 5 ? [b.h / 3, b.h * 2 / 3] : null;
      return `<g class="lib__book" style="--x:${b.x}px;--to:${b.to}px;--lean:${b.lean}deg;--d:${b.d}ms;stroke:var(--g-${b.c}-a)">
        <rect x="0" y="${-b.h}" width="${b.w}" height="${b.h}"/>
        ${m ? `<path d="M0 ${-m[0].toFixed(2)}h${b.w}M0 ${-m[1].toFixed(2)}h${b.w}"/>`
            : `<path d="M.9 ${-b.h + 2.2}h${(b.w - 1.8).toFixed(1)}M.9 ${-b.h + 3.6}h${(b.w - 1.8).toFixed(1)}M.9 -2.2h${(b.w - 1.8).toFixed(1)}M.9 -3.6h${(b.w - 1.8).toFixed(1)}"/>`}
      </g>`; }).join('')}
  </svg>`;
}

// Stories by sector: a plain picture of what is in the book so far. No ranks, no winner.
// Three states share one layout: nothing yet (or submissions not open), the first few in, and every sector in.
function Leaderboard() {
  const w = windowPhase(), rows = board(), total = rows.reduce((a, r) => a + r.stories, 0);
  const withStories = rows.filter(r => r.stories > 0).length, max = Math.max(1, ...rows.map(r => r.stories + r.pending));
  const opens = fmtDate(parseDate(WINDOW.start));
  const title = total === 0 ? 'No stories yet' : withStories < rows.length ? 'The first stories are in' : 'Stories from every sector';
  const under = total === 0
    ? (w.phase === 'before' ? `Submissions open on ${opens}. Stories will gather here from then.` : 'The first story will appear here as soon as it is submitted.')
    : `from ${withStories} ${withStories === 1 ? 'sector' : 'sectors'}`;
  return `<section class="tile board wide ${total === 0 ? 'is-empty' : ''}" id="leaderboard"><div class="wide__side pside">
      <div class="pside__top"><div><p class="eyebrow">The yearbook so far</p><h2 class="pside__title">${title}</h2><p class="muted">Across FNC India</p></div>
        <span class="tile__picto">${LibraryIcon(56)}</span></div>
      <div class="pside__meter">
        <div class="pside__pct"><b><span data-count="${total}">0</span></b><span>${total === 1 ? 'story' : 'stories'} shared</span></div>
        <p class="t-label" style="margin-top:.5rem">${under}</p>
      </div>
      <p class="pside__foot">${summaryData.updatedAt ? `<span class="tag tag--outline">Synced ${fmtDate(new Date(summaryData.updatedAt))}</span>` : '<span class="tag tag--outline">Live count</span>'}${has(state.form.sector) ? '' : '<span class="helper">Your sector is highlighted here once it has been selected.</span>'}</p>
    </div>
    <ul class="board__list wide__main">${rows.map((r, i) => `<li class="board__row ${r.mine ? 'is-me' : ''} ${r.stories ? '' : 'is-zero'}" style="--i:${i}">
      <div><div class="board__name">${esc(r.sector)} ${r.mine ? '<span class="tag tag--blue">Your sector</span>' : ''}</div>
        ${r.pending ? `<div class="board__meta">${r.stories ? `Your draft will make it ${r.stories + 1}` : total === 0 ? 'Your draft would be the first story in' : 'Your draft will be its first story'}</div>` : ''}</div>
      <div class="board__pts">${r.stories ? `<b>${r.stories}</b><small>${r.stories === 1 ? 'story' : 'stories'}</small>` : '<b aria-label="No stories yet">–</b>'}</div>
      <div class="board__bar"><i data-w="${(r.stories / max * 100).toFixed(1)}"></i>${r.pending ? `<i class="pending" data-w="${(r.pending / max * 100).toFixed(1)}"></i>` : ''}</div>
    </li>`).join('')}</ul>
  </section>`;
}

// One line on what each of the six parts needs. Shown in the 'Your story' tile.
const PART_HINTS = {
  details: 'Your sector, service line and who to contact.',
  story: 'Theme, title, a short summary and the key takeaways.',
  impact: 'Client context, your contribution and the outcomes.',
  assets: 'Up to five photos or videos, sent straight to SharePoint.',
  people: 'A featured voice and their quote, if there is one.',
  approval: 'Lead sign-off and clearance to publish.',
};
function ClosingBand() {
  return `  <section class="sec sec--tight"><div class="grid"><div class="closing">
    <div class="closing__art">${picto('india', 72, { grad: 'brand' })}</div>
    <div><h2>One yearbook. Every sector of FNC India.</h2><p>Publishing ${fmtDate(parseDate(TIMELINE[9].end), true)}. ${state.submitted ? 'Thank you for contributing your team\u2019s story.' : 'We would be glad to feature your team\u2019s work.'}</p></div>
    <a class="btn btn--primary" href="#/submit">${storyLabel()}${icon('arrowRight', 16, 'icon--fwd')}</a>
  </div></div></section>`;
}

function renderOverview() {
  $('#main').innerHTML = `<div class="view">${Hero()}${SHOW_TIMELINE ? Timeline() : ''}
    <section class="sec sec--tight"><div class="grid ov-row">${ProgressTile()}${Leaderboard()}</div></section>
    ${ClosingBand()}</div>`;
  countUp(); growBars(); initHeroFx();
  if (ui.celebrate) { ui.celebrate = false; confetti(); const h = $('#hero-title'); if (h) h.focus({ preventScroll: true }); }
  if (ui.pendingScroll) { const id = ui.pendingScroll; ui.pendingScroll = null; setTimeout(() => scrollToSection(id), 60); }
}
function scrollToSection(id) {
  const el = document.getElementById(id);
  if (el) el.scrollIntoView({ behavior: reducedMotion() ? 'auto' : 'smooth', block: 'start' });
}

/* 8. Submission flow ======================================================= */

/* Field primitives --------------------------------------------------------- */
const fieldOk = key => { for (const s of SECTIONS) { const it = sectionItems(s.id).find(i => i[0] === key); if (it) return it[2]; } return has(state.form[key]); };
const labelHtml = (key, label, o = {}) => `<label class="label" ${o.for === false ? '' : `for="f-${key}"`} data-check="${key}">${label}${o.optional ? ' <span class="opt">(optional)</span>' : ''}<span class="label__ok">${stIcon('ok', 14)}</span></label>`;

function fText(key, label, o = {}) {
  const v = state.form[key];
  return `<div class="field" data-wrap="${key}">
    <div class="field__top">${labelHtml(key, label, o)}${o.counter ? `<span class="counter" data-counter="${key}"></span>` : ''}</div>
    <input class="input" id="f-${key}" data-field="${key}" type="${o.type || 'text'}" value="${esc(v)}" ${o.max ? `maxlength="${o.max}"` : ''} placeholder="${esc(o.placeholder || '')}" autocomplete="${o.auto || 'off'}">
    ${o.after || ''}<div class="helper" data-helper="${key}">${o.helper || ''}</div></div>`;
}
function fArea(key, label, o = {}) {
  return `<div class="field" data-wrap="${key}">
    <div class="field__top">${labelHtml(key, label, o)}${o.counter ? `<span class="counter" data-counter="${key}"></span>` : ''}</div>
    <textarea class="input" id="f-${key}" data-field="${key}" rows="${o.rows || 4}" ${o.max ? `maxlength="${o.max}"` : ''} placeholder="${esc(o.placeholder || '')}">${esc(state.form[key])}</textarea>
    <div class="helper">${o.helper || ''}</div></div>`;
}
function fSelect(key, label, options, o = {}) {
  const v = state.form[key];
  return `<div class="field" data-wrap="${key}">
    <div class="field__top">${labelHtml(key, label, o)}</div>
    <div class="select"><select class="input select__el ${v ? '' : 'is-empty'}" id="f-${key}" data-field="${key}">
      <option value="" ${v ? '' : 'selected'} disabled hidden>Choose an option</option>
      ${options.map(x => `<option ${x === v ? 'selected' : ''}>${esc(x)}</option>`).join('')}</select>${icon('chevronDown', 16, 'select__chev')}</div>
    <div class="helper">${o.helper || ''}</div></div>`;
}
function fRadios(key, legend, options, o = {}) {
  const v = state.form[key];
  return `<fieldset class="field"><legend class="label" data-check="${key}" style="margin-bottom:.75rem">${legend}<span class="label__ok">${stIcon('ok', 14)}</span></legend>
    <div class="radios ${o.vertical ? 'radios--v' : ''}">${options.map(([val, lab]) => `<label class="radio"><input type="radio" name="f-${key}" value="${val}" data-field="${key}" data-rerender ${v === val ? 'checked' : ''}><span class="radio__dot"></span><span>${lab}</span></label>`).join('')}</div>
    <div class="helper">${o.helper || ''}</div></fieldset>`;
}

/* Steps -------------------------------------------------------------------- */
const StepForms = {
  details: () => `<div class="form">
    <div class="form__row form__row--2">${fSelect('sector', 'Sector', SECTORS)}${fSelect('serviceLine', 'Service line', SERVICE_LINES)}</div>
    ${fText('submittedBy', 'Content submitted by', { placeholder: 'Your full name', auto: 'name' })}
    ${fText('email', "Submitter's email ID", { type: 'email', placeholder: 'name@ibm.com', auto: 'email', helper: 'We only use this to follow up on this story.' })}
    ${fText('owner', 'Content owner / primary contact', { placeholder: 'Who should the yearbook team contact about this story?', helper: 'Can be you or someone else on the team.' })}
  </div>`,

  story: () => {
    const f = state.form, t = themeOf(f);
    return `<div class="form">
    <fieldset class="field"><legend class="label" data-check="theme" style="margin-bottom:.5rem">Which theme does the story align with?<span class="label__ok">${stIcon('ok', 14)}</span></legend>
      <div class="ttiles">${THEMES.map(th => `<label class="ttile tone-${th.tone} ${f.theme === th.id ? 'is-selected' : ''}">
        <input type="radio" name="f-theme" value="${th.id}" data-field="theme" data-rerender ${f.theme === th.id ? 'checked' : ''}>
        <span class="ttile__picto">${SectionIcon(th.id, 48)}</span><span class="ttile__bar"></span><span class="ttile__name">${esc(th.name)}</span><span class="ttile__sub">${th.subs.length} focus areas</span>
        <span class="ttile__check"><span class="on">${stIcon('ok', 20)}</span><span class="off">${stIcon('todo', 20)}</span></span></label>`).join('')}</div>
    </fieldset>
    ${t ? `<div class="field reveal"><div class="field__top"><span class="label" data-check="subTheme">Focus area within ${esc(t.name)} <span class="opt">(optional)</span><span class="label__ok">${stIcon('ok', 14)}</span></span></div>
      <div class="chips">${t.subs.map(s => `<button type="button" class="chip" data-action="subtheme" data-val="${esc(s)}" aria-pressed="${f.subTheme === s}">${esc(s)}</button>`).join('')}</div></div>` : ''}
    <div class="form__row form__row--2">${fSelect('market', 'Which market is the story from?', MARKETS)}${fSelect('contentType', 'Content type', CONTENT_TYPES)}</div>
    ${fText('title', 'Content title', { counter: true, max: 120, placeholder: 'A short headline for the story', helper: 'Recommended: 60–80 characters.',
      after: '<div class="meter" data-meter="title"><span class="meter__zone"></span><span class="meter__fill"></span></div>' })}
    ${fArea('summary', 'Content summary', { counter: true, max: 300, rows: 3, placeholder: 'The story in two or three sentences', helper: 'Maximum 300 characters.' })}
    ${fArea('highlights', 'Key highlights / takeaways', { counter: true, max: 500, rows: 4, placeholder: 'Three or four points worth remembering', helper: 'Maximum 500 characters.' })}
    ${fArea('fullContent', 'Full content', { optional: true, counter: true, rows: 8, placeholder: 'The full story, in as much detail as you wish', helper: `Recommended: 1,500–2,000 characters, including spaces.` })}
  </div>`; },

  impact: () => `<div class="form">
    ${fArea('clientContext', 'What is the client context, and why does the client value this story?', { rows: 4, placeholder: 'The situation the client was in and what mattered to them' })}
    ${fArea('contribution', "What was FNC India's unique contribution to the story?", { rows: 4, placeholder: 'What the team brought that nobody else could' })}
    ${fArea('impact', 'Key business impact / measurable outcomes', { rows: 4, placeholder: 'Where available, figures help: time saved, cost reduced, people upskilled', helper: 'Only figures cleared for publication, please.' })}
    <div class="field" data-wrap="people"><div class="field__top">${labelHtml('people', 'People / teams involved', { for: false })}</div>
      <div id="taginput">${TagInput()}</div><div class="helper">Enter or a comma adds each name or team.</div></div>
  </div>`,

  assets: () => `<div class="form">
    <div><h3 class="group-title" data-check="assets">Supporting visuals <span class="label__ok">${stIcon('ok', 14)}</span></h3>
      <p class="helper">High-resolution originals are best. Files upload directly into your story's folder in SharePoint.</p>
      <div data-uploader="assets"></div></div>
    <div><h3 class="group-title" data-check="logo">Client logo <span class="opt muted" style="font-weight:400">(optional)</span> <span class="label__ok">${stIcon('ok', 14)}</span></h3>
      <p class="helper">The latest client logo that should appear with the story. Only a logo cleared for use, please.</p>
      <div data-uploader="logo"></div></div>
  </div>`,

  people: () => { const f = state.form; return `<div class="form">
    ${fRadios('featured', 'Does this story feature a client or an IBM market leader?', [['yes', 'Yes'], ['no', 'No']])}
    ${f.featured === 'yes' ? `<div class="form reveal">
      <div class="form__row form__row--2">${fText('fpName', 'Name', { placeholder: 'Full name' })}${fText('fpRole', 'Designation', { placeholder: 'Role and organisation' })}</div>
      ${fArea('fpQuote', 'Quote', { optional: true, rows: 3, max: 400, counter: true, placeholder: 'In their words: what did this work mean?', helper: 'If applicable.' })}
      <div><h3 class="group-title" data-check="fpPhoto">Photograph of featured person <span class="opt muted" style="font-weight:400">(optional)</span> <span class="label__ok">${stIcon('ok', 14)}</span></h3>
        <p class="helper">A clear head-and-shoulders photo works best.</p><div data-uploader="fpPhoto"></div></div>
    </div>` : f.featured === 'no' ? `<div class="note reveal"><span class="note__icon">${stIcon('current', 20)}</span><div class="note__body">No problem. Your story will run without a featured quote.</div></div>` : ''}
  </div>`; },

  approval: () => { const f = state.form; return `<div class="form">
    ${fRadios('reviewed', 'Has the content been reviewed by the respective practice / vertical lead?', [['approved', 'Yes – Approved'], ['pending', 'Pending approval'], ['none', 'Not yet reviewed']], { vertical: true })}
    ${f.reviewed && f.reviewed !== 'none' ? `<div class="reveal">${fText('approver', "Approver's name and designation", { placeholder: 'e.g. name, Practice Lead' })}</div>` : ''}
    ${f.reviewed && f.reviewed !== 'approved' ? `<div class="note note--warning reveal"><span class="note__icon">${stIcon('warn', 20)}</span><div class="note__body"><span class="note__title">Lead approval is still open.</span> You can submit now, and the yearbook team will see this story as awaiting approval.</div></div>` : ''}
    ${fRadios('cleared', 'Are all images, videos and quotes cleared for publication?', [['yes', 'Yes'], ['pending', 'Pending clearance'], ['na', 'Not applicable']], { vertical: true })}
  </div>`; },

  review: () => Review(),
};

function TagInput() {
  return `<div class="taginput" data-action="focus-tag">${state.form.people.map((p, i) => `<span class="tag tag--blue">${esc(p)}<button type="button" class="tag__x" data-action="tag-remove" data-i="${i}" aria-label="Remove ${esc(p)}">${icon('close', 12)}</button></span>`).join('')}
    <input id="f-people" type="text" placeholder="${state.form.people.length ? 'Add another' : 'e.g. Finance Ops squad'}" aria-label="Add a person or team"></div>`;
}
function addPerson(raw) {
  const v = raw.replace(/,/g, '').trim();
  if (!v || state.form.people.includes(v)) return;
  state.form.people.push(v);
  $('#taginput').innerHTML = TagInput(); $('#f-people').focus(); onChange();
}

/* Review ------------------------------------------------------------------- */
const LABELS = { approved: 'Yes – Approved', pending: 'Pending', none: 'Not yet reviewed', yes: 'Yes', no: 'No', na: 'Not applicable' };
function Review(readOnly = false) {
  const f = state.form, c = completion(), t = themeOf(f);
  const missing = []; SECTIONS.forEach((s, i) => sectionStat(s.id).items.filter(it => !it[2]).forEach(it => missing.push([i, s.title, it[1]])));
  const val = (v, required = true) => has(v) ? `<dd>${esc(v)}</dd>` : `<dd class="${required ? 'is-missing' : 'is-empty'}">${required ? 'Missing' : 'Not provided'}</dd>`;
  const files = (list, required) => { const u = uploaded(list); return u.length
    ? `<dd><div class="rv__thumbs">${u.map(x => x.thumb ? `<img src="${x.thumb}" alt="${esc(x.name)}">` : '').join('')}</div>${u.length} ${u.length === 1 ? 'file' : 'files'} in SharePoint</dd>`
    : `<dd class="${required ? 'is-missing' : 'is-empty'}">${required ? 'Missing' : 'Not provided'}</dd>`; };
  const rows = {
    details: `<dt>Sector</dt>${val(f.sector)}<dt>Service line</dt>${val(f.serviceLine)}<dt>Submitted by</dt>${val(f.submittedBy)}<dt>Email</dt>${validEmail(f.email) ? `<dd>${esc(f.email)}</dd>` : '<dd class="is-missing">Missing or not valid</dd>'}<dt>Content owner</dt>${val(f.owner)}`,
    story: `<dt>Theme</dt>${val(t ? t.name + (f.subTheme ? ' · ' + f.subTheme : '') : '')}<dt>Market</dt>${val(f.market)}<dt>Title</dt>${val(f.title)}<dt>Content type</dt>${val(f.contentType)}<dt>Summary</dt>${val(f.summary)}<dt>Key highlights</dt>${val(f.highlights)}<dt>Full content</dt>${has(f.fullContent) ? `<dd>${num(f.fullContent.length)} characters</dd>` : '<dd class="is-empty">Not provided</dd>'}`,
    impact: `<dt>Client context</dt>${val(f.clientContext)}<dt>FNC India contribution</dt>${val(f.contribution)}<dt>Business impact</dt>${val(f.impact)}<dt>People / teams</dt>${val(f.people.join(', '))}`,
    assets: `<dt>Supporting visuals</dt>${files(f.assets, true)}<dt>Client logo</dt>${files(f.logo, false)}`,
    people: `<dt>Featured person</dt>${val(LABELS[f.featured])}${f.featured === 'yes' ? `<dt>Name</dt>${val(f.fpName)}<dt>Designation</dt>${val(f.fpRole)}<dt>Quote</dt>${val(f.fpQuote, false)}<dt>Photograph</dt>${files(f.fpPhoto, false)}` : ''}`,
    approval: `<dt>Lead review</dt>${val(f.reviewed === 'pending' ? 'Pending approval' : LABELS[f.reviewed])}${f.reviewed !== 'none' ? `<dt>Approver</dt>${val(f.approver)}` : ''}<dt>Publication clearance</dt>${val(f.cleared === 'pending' ? 'Pending clearance' : LABELS[f.cleared])}`,
  };
  return `<div class="form">
    ${readOnly ? '' : c.complete
      ? `<div class="note note--success"><span class="note__icon">${stIcon('ok', 20)}</span><div class="note__body"><span class="note__title">Everything is in.</span> Your story is ready to submit.</div></div>`
      : `<div class="note note--warning" id="missing"><span class="note__icon">${stIcon('warn', 20)}</span><div class="note__body"><span class="note__title">${missing.length} required ${missing.length === 1 ? 'answer is' : 'answers are'} missing.</span> The story can be submitted once ${missing.length === 1 ? 'it is' : 'they are'} complete.
          <ul>${missing.slice(0, 8).map(([i, s, l]) => `<li><button class="link" data-action="step" data-step="${i}">${esc(s)}: ${esc(l)}</button></li>`).join('')}${missing.length > 8 ? `<li class="muted">and ${missing.length - 8} more</li>` : ''}</ul></div></div>`}
    <div class="rv">${SECTIONS.map((s, i) => { const st = sectionStat(s.id); return `<section class="rv__sec">
      <div class="rv__head"><span class="rv__art">${SectionIcon(s.id, 32)}</span><h3>${esc(s.title)}</h3>${readOnly ? '' : `${stIcon(st.complete ? 'ok' : 'warn')}<button class="btn btn--ghost btn--sm" data-action="step" data-step="${i}">Edit${icon('edit', 16)}</button>`}</div>
      <dl>${rows[s.id]}</dl></section>`; }).join('')}</div>
  </div>`;
}

/* Progress indicator ------------------------------------------------------- */
function ProgressIndicator() {
  const c = completion();
  const info = STEPS.map((s, i) => {
    if (s.id === 'review') return { s, i, done: false, sub: c.complete ? 'Ready to submit' : `${c.total - c.done} to go` };
    const st = sectionStat(s.id);
    return { s, i, done: st.complete, sub: st.complete ? 'Complete' : st.done ? `${st.done} of ${st.total} answered` : 'Not started' };
  });
  return `<ol class="pi">${info.map(({ s, i, done, sub }) => { const cur = i === state.step;
      return `<li><button class="pi__step ${cur ? 'is-current' : done ? 'is-done' : ''}" data-action="step" data-step="${i}" ${cur ? 'aria-current="step"' : ''}>
        ${stIcon(done ? 'done' : cur ? 'current' : 'todo')}<span class="pi__text"><span class="pi__label">${esc(s.title)}</span><span class="pi__sub">${sub}</span></span></button></li>`; }).join('')}</ol>
    <div class="pi-compact">
      <div class="pi-compact__segs">${info.map(({ s, i, done }) => `<button class="pi-compact__seg ${i === state.step ? 'is-current' : done ? 'is-done' : ''}" data-action="step" data-step="${i}" aria-label="Go to ${esc(s.title)}"></button>`).join('')}</div>
      <div class="pi-compact__label"><b>${esc(STEPS[state.step].title)}</b><span>Step ${state.step + 1} of ${STEPS.length}</span></div>
    </div>`;
}

/* Rail --------------------------------------------------------------------- */
function Rail() {
  const f = state.form, t = themeOf(f);
  const cover = uploaded(f.assets).find(a => a.thumb);
  const quote = f.featured === 'yes' && has(f.fpQuote);
  const preview = `<div><div class="rail__label"><span class="t-label">Yearbook preview</span><span class="t-label">Live</span></div>
    <article class="pv__page ${t ? `tone-${t.tone}` : ''}">
      <div class="pv__img" ${cover ? `style="background-image:url(${cover.thumb})"` : ''}>${cover ? '' : icon('image', 32)}</div>
      <div class="pv__body">
        <div class="pv__meta">${t ? `<span class="tag tag--${t.tone}">${esc(t.name)}</span>` : '<span class="tag">Theme</span>'}${has(f.market) ? `<span>${esc(f.market)}</span>` : ''}</div>
        ${has(f.title) ? `<h3 class="pv__title">${esc(f.title)}</h3>` : '<span class="skel skel--lg"></span>'}
        ${has(f.summary) ? `<p class="pv__sum">${esc(f.summary)}</p>` : '<div><span class="skel"></span><span class="skel"></span><span class="skel skel--w60"></span></div>'}
        ${quote ? `<blockquote class="pv__quote">“${esc(f.fpQuote)}”<footer>${esc(f.fpName)}${has(f.fpRole) ? ', ' + esc(f.fpRole) : ''}</footer></blockquote>` : ''}
        <div class="pv__foot">${has(f.sector) ? esc(f.sector) : 'Sector'} · ${has(f.serviceLine) ? esc(f.serviceLine) : 'Service line'}</div>
      </div></article>
    <p class="helper">Illustrative only. The yearbook team produces the final layout.</p></div>`;

  return `<div class="rail">${preview}</div>`;
}

/* Flow shell --------------------------------------------------------------- */
// What the story page becomes after submitting: the same content, read-only, with no way to send it again.
function renderSubmitted() {
  const sb = state.submitted, f = state.form;
  $('#main').innerHTML = `<div class="view">
    <div class="flow__head"><div class="grid"><div class="col-full">
      <nav class="crumbs" aria-label="Breadcrumb"><a href="#/">Overview</a><span>/</span><span>Your submission</span></nav>
      <div class="flow__titlerow"><h1 class="flow__title">${esc(f.title)}</h1>
        <div class="flow__stat"><span class="tag tag--green">${stIcon('ok', 14)} Submitted ${fmtDate(parseDate(sb.at), true)}</span><span class="tag tag--outline mono">${esc(sb.id)}</span></div></div>
    </div></div></div>
    <div class="grid flow">
      <div class="flow__main flow__main--wide">
        <div class="note note--success" style="margin-bottom:var(--cds-spacing-06)"><span class="note__icon">${stIcon('ok', 20)}</span><div class="note__body"><span class="note__title">This story has been submitted.</span> It can no longer be edited or sent again from here. If anything needs to change, your Sector / SL SPOC can help.</div></div>
        ${Review(true)}
        <div class="actions"><span></span><div class="btn-set"><a class="btn btn--primary" href="#/">Back to overview${icon('arrowRight', 16, 'icon--fwd')}</a></div></div>
      </div>
      <aside class="flow__rail" aria-label="Yearbook preview">${Rail()}</aside>
    </div></div>`;
}

function renderSubmit(dir = 0) {
  if (state.submitted) { renderSubmitted(); return; }
  const w = windowPhase();
  $('#main').innerHTML = `<div class="view">
    <div class="flow__head"><div class="grid"><div class="col-full">
      <nav class="crumbs" aria-label="Breadcrumb"><a href="#/">Overview</a><span>/</span><span>Your story</span></nav>
      <div class="flow__titlerow"><h1 class="flow__title" id="flow-title"></h1>
        <div class="flow__stat"><span class="saved" id="saved">${stIcon('ok', 14)}<span>Draft saved</span></span>
          ${w.phase === 'open' ? `<span class="tag tag--outline">${icon('time', 12)} ${w.days === 0 ? 'Closes today' : `${w.days} ${w.days === 1 ? 'day' : 'days'} left`}</span>` : ''}</div></div>
      <div class="flow__progress"><div class="pbar pbar--grad pbar--sm" role="progressbar" aria-label="Story completion" aria-valuemin="0" aria-valuemax="100" id="flow-bar"><div class="pbar__fill"></div></div><b id="flow-pct"></b></div>
      ${w.phase === 'after' ? `<div class="note note--warning" style="margin-top:1rem"><span class="note__icon">${stIcon('warn', 20)}</span><div class="note__body"><span class="note__title">The submission window closed on ${fmtDate(parseDate(WINDOW.end))}.</span> Your Sector / SL SPOC can advise on late submissions.</div></div>` : ''}
    </div></div></div>
    <div class="grid flow">
      <nav class="flow__nav" id="pi" aria-label="Submission steps"></nav>
      <div class="flow__main"><div class="step" id="step"></div></div>
      <aside class="flow__rail" id="rail" aria-label="Yearbook preview"></aside>
    </div></div>`;
  renderStep(dir);
}

function renderStep(dir = 0, keepFocus = false) {
  const s = STEPS[state.step], last = state.step === STEPS.length - 1, c = completion();
  const active = keepFocus ? document.activeElement : null;
  const focusSel = active && active.dataset && active.dataset.field ? `[data-field="${active.dataset.field}"]${active.type === 'radio' ? `[value="${active.value}"]` : ''}` : null;
  const el = $('#step');
  el.innerHTML = `<header class="step__head"><div><p class="eyebrow">${String(state.step + 1).padStart(2, '0')} / ${String(STEPS.length).padStart(2, '0')}</p><h2 id="step-title" tabindex="-1">${esc(s.title)}</h2><p class="lede">${esc(s.intro)}</p></div>
      <div class="step__picto ${keepFocus ? 'is-still' : 'is-play'}">${SectionIcon(s.id, 88)}</div></header>
    ${StepForms[s.id]()}
    <div class="actions">
      <a class="btn btn--ghost" href="#/">Save and exit</a>
      <div class="btn-set">
        ${state.step > 0 ? `<button class="btn btn--secondary" data-action="back">${icon('arrowLeft', 16, 'icon--back')}Back</button>` : ''}
        ${last ? `<button class="btn btn--primary" data-action="submit" id="submit-btn" ${c.complete ? '' : 'disabled'}>Submit story${icon('arrowRight', 16, 'icon--fwd')}</button>`
               : `<button class="btn btn--primary" data-action="next"><span class="btn__long">${state.step === STEPS.length - 2 ? 'Check and submit' : 'Next: ' + esc(STEPS[state.step + 1].title)}</span><span class="btn__short">Next</span>${icon('arrowRight', 16, 'icon--fwd')}</button>`}
      </div>
    </div>`;
  const sp = el.querySelector('.step__picto.is-play'); if (sp) setTimeout(() => sp.classList.remove('is-play'), 1800);
  if (dir) { el.classList.remove('enter-fwd', 'enter-back'); void el.offsetWidth; el.classList.add(dir > 0 ? 'enter-fwd' : 'enter-back'); }
  $$('[data-uploader]', el).forEach(u => drawUploader(u.dataset.uploader));
  refreshMeta();
  if (focusSel) { const t = $(focusSel, el); if (t) t.focus(); }
}

// Everything outside the form that reacts to an answer. Never re-renders inputs.
function refreshMeta() {
  if (ui.view !== 'submit' || state.submitted) return;
  const f = state.form, c = completion();
  $('#pi').innerHTML = ProgressIndicator();
  $('#rail').innerHTML = Rail();
  $('#flow-title').textContent = has(f.title) ? f.title : 'New story';
  $('#flow-bar .pbar__fill').style.width = c.pct + '%';
  $('#flow-bar').setAttribute('aria-valuenow', c.pct);
  $('#flow-pct').textContent = c.pct + '%';
  $$('[data-check]').forEach(el => {
    const k = el.dataset.check;
    const ok = ['logo', 'fpPhoto'].includes(k) ? uploaded(f[k]).length > 0 : fieldOk(k);
    el.classList.toggle('is-done', ok);
  });
  $$('[data-counter]').forEach(el => {
    const k = el.dataset.counter, n = f[k].length;
    if (k === 'title') { const good = inSweetSpot(f); el.textContent = good ? `${n} · in the sweet spot` : `${n} / 60–80`; el.classList.toggle('is-good', good); el.classList.toggle('is-over', n > 80); }
    else if (k === 'fullContent') { el.textContent = `${num(n)} / 1,500–2,000`; el.classList.toggle('is-good', n >= 1500 && n <= 2000); el.classList.toggle('is-over', n > 2000); }
    else { const max = $(`#f-${k}`).maxLength; el.textContent = `${n}/${max}`; el.classList.toggle('is-over', n >= max); }
  });
  const meter = $('[data-meter="title"]');
  if (meter) { const n = f.title.length; meter.classList.toggle('is-good', inSweetSpot(f)); meter.classList.toggle('is-over', n > 80); $('.meter__fill', meter).style.width = clamp(n, 0, 100) + '%'; }
  const sb = $('#submit-btn'); if (sb && !sb.dataset.busy) sb.disabled = !c.complete;
  $$('.hdr__nav a[href="#/submit"]').forEach(a => { a.textContent = storyLabel(); });
}

function onChange() { save(); refreshMeta(); }

function goStep(i) {
  if (state.submitted) { if (ui.view !== 'submit') location.hash = '#/submit'; return; }   // locked: open the read-only view
  const next = clamp(i, 0, STEPS.length - 1), dir = Math.sign(next - state.step) || 1;
  state.step = next; save();
  if (ui.view !== 'submit') { location.hash = '#/submit'; return; }
  renderStep(dir);
  window.scrollTo({ top: 0, behavior: reducedMotion() ? 'auto' : 'smooth' });
  $('#step-title').focus({ preventScroll: true });
}

function markSubmitted() {
  const f = state.form, t = today();
  const id = ensureDraftId();
  state.submitted = {
    id,
    at: `${t.getFullYear()}-${String(t.getMonth() + 1).padStart(2, '0')}-${String(t.getDate()).padStart(2, '0')}`,
    ts: Date.now(),
    assets: uploaded(f.assets).length,
    pending: f.reviewed !== 'approved',
  };
  state.stories = [{ id, sector: f.sector }];
  ui.celebrate = true; save();
}

function buildSubmissionPayload() {
  const f = state.form, t = themeOf(f), id = ensureDraftId();
  const folderUrl = `${spBaseUrl()}/${CONFIG.SP_LIBRARY_NAME}/${id}`;
  const assetList = list => uploaded(list).map(x => x.name).join(', ');
  const fullObj = {
    id,
    submittedAt: new Date().toISOString(),
    ...f,
    assets: uploaded(f.assets).map(x => ({ name: x.name, size: x.size, type: x.type, spUrl: x.spUrl || '' })),
    logo: uploaded(f.logo).map(x => ({ name: x.name, size: x.size, type: x.type, spUrl: x.spUrl || '' })),
    fpPhoto: uploaded(f.fpPhoto).map(x => ({ name: x.name, size: x.size, type: x.type, spUrl: x.spUrl || '' })),
  };
  return {
    Title: f.title,
    ReferenceId: id,
    Sector: f.sector,
    ServiceLine: f.serviceLine,
    SubmittedBy: f.submittedBy,
    SubmitterEmail: f.email,
    ContentOwner: f.owner,
    Theme: t ? t.name : f.theme,
    SubTheme: f.subTheme || '',
    Market: f.market,
    ContentType: f.contentType,
    Summary: f.summary,
    Highlights: f.highlights,
    FullContent: f.fullContent || '',
    ClientContext: f.clientContext,
    UniqueContribution: f.contribution,
    BusinessImpact: f.impact,
    PeopleInvolved: f.people.join(', '),
    AssetsFolderUrl: folderUrl,
    AssetFiles: assetList(f.assets),
    FeaturedLeader: f.featured,
    FeaturedPersonName: f.fpName || '',
    FeaturedPersonRole: f.fpRole || '',
    FeaturedPersonQuote: f.fpQuote || '',
    LeadReviewStatus: f.reviewed,
    Approver: f.approver || '',
    PublicationClearance: f.cleared,
    PayloadJson: JSON.stringify(fullObj),
  };
}

async function submitStory() {
  if (state.submitted || !completion().complete) return;
  const btn = $('#submit-btn');
  if (!isSharePoint()) {
    const id = ensureDraftId();
    const where = location.protocol === 'file:' ? 'downloaded local file (file://)' : (location.host || location.protocol || 'sandboxed preview');
    openModal({
      label: `Story reference · ${id}`,
      title: 'SharePoint session not available here',
      body: `<p>This page is running inside a <strong>${esc(where)}</strong>, so the browser cannot send your IBM SharePoint session cookies to <strong>${esc(CONFIG.SP_SITE_URL)}</strong>.</p>
        <p class="helper" style="margin-top:.5rem">To write directly to <strong>${esc(CONFIG.SP_LIST_NAME)}</strong>, the page must run directly on <code>ibm.sharepoint.com</code> (not downloaded as <code>file://</code> or in a sandboxed preview).</p>
        <div style="display:flex;flex-wrap:wrap;gap:.75rem;margin-top:1.25rem">
          <button type="button" class="btn btn--secondary" data-action="copy-payload">Copy submission JSON</button>
          <button type="button" class="btn btn--primary" data-action="confirm-submitted">Preview submitted state${icon('checkmark', 16)}</button>
        </div>`,
    });
    return;
  }

  btn.dataset.busy = '1'; btn.disabled = true; btn.innerHTML = `Submitting…${spinner()}`;
  try {
    const digest = await getSpDigest();
    const payload = buildSubmissionPayload();
    const res = await fetch(`${spBaseUrl()}/_api/web/lists/getbytitle('${encodeURIComponent(CONFIG.SP_LIST_NAME)}')/items`, {
      method: 'POST',
      headers: {
        'Accept': 'application/json;odata=nometadata',
        'Content-Type': 'application/json;odata=nometadata',
        'X-RequestDigest': digest,
      },
      credentials: 'same-origin',
      body: JSON.stringify(payload),
    });
    if (!res.ok) {
      const errTxt = await res.text().catch(() => '');
      throw new Error(`SharePoint returned ${res.status}${errTxt ? ': ' + errTxt.slice(0, 140) : ''}`);
    }
    markSubmitted();
    location.hash = '#/';
  } catch (err) {
    delete btn.dataset.busy; btn.disabled = false; btn.innerHTML = `Submit story${icon('arrowRight', 16, 'icon--fwd')}`;
    toast({ kind: 'error', title: 'Could not save to SharePoint List', sub: err.message || 'Please check list permissions or copy your JSON backup.' });
    openModal({
      label: `Story reference · ${ensureDraftId()}`,
      title: 'Submission backup',
      body: `<p>Saving to the SharePoint List failed: <strong>${esc(err.message)}</strong></p>
        <p class="helper" style="margin-top:.5rem">Your draft is still saved in this browser. You can copy the JSON payload below or retry.</p>
        <div style="display:flex;flex-wrap:wrap;gap:.75rem;margin-top:1.25rem">
          <button type="button" class="btn btn--primary" data-action="copy-payload">Copy submission JSON</button>
        </div>`,
    });
  }
}

/* 9. SharePoint Document Library uploader ================================= */

const fmtSize = b => b >= 1e9 ? (b / 1e9).toFixed(1) + ' GB' : b >= 1e6 ? (b / 1e6).toFixed(1) + ' MB' : Math.max(1, Math.round(b / 1e3)) + ' KB';
const kindOf = type => (type || '').split('/')[0];
const kindLabel = { image: 'Image', video: 'Video', audio: 'Audio' };
const uid = () => 'f' + Math.random().toString(36).slice(2, 9);
const safeSpName = name => name.replace(/[#%&*:<>?\/\\{|}~]/g, '_');

function spPathParts(key) {
  return [CONFIG.SP_LIBRARY_NAME, ensureDraftId(), UPLOADERS[key].folder];
}
function spFolderRelUrl(key) {
  return `${spSiteRelPath()}/${spPathParts(key).join('/')}`;
}

async function ensureSpFolder(relUrl, digest) {
  const parts = relUrl.replace(/^\/+/, '').split('/');
  const siteParts = spSiteRelPath().replace(/^\/+/, '').split('/').filter(Boolean);
  // Create from the library subfolder onward (story ref folder, then Assets / Client logo / Featured people)
  for (let i = siteParts.length + 2; i <= parts.length; i++) {
    const sub = '/' + parts.slice(0, i).join('/');
    const res = await fetch(`${spBaseUrl()}/_api/web/folders`, {
      method: 'POST',
      headers: {
        'Accept': 'application/json;odata=nometadata',
        'Content-Type': 'application/json;odata=nometadata',
        'X-RequestDigest': digest,
      },
      credentials: 'same-origin',
      body: JSON.stringify({ ServerRelativeUrl: sub }),
    });
    if (!res.ok && res.status !== 409) {
      const txt = await res.text().catch(() => '');
      if (!/already exists/i.test(txt)) throw new Error(`Folder creation failed (${res.status})`);
    }
  }
}

function drawUploader(key) {
  const host = $(`[data-uploader="${key}"]`); if (!host) return;
  const cfg = UPLOADERS[key], list = state.form[key];
  const live = list.filter(f => !f.invalid), full = live.length >= cfg.max;
  const totalSize = uploaded(list).reduce((a, f) => a + f.size, 0), path = spPathParts(key);
  const types = cfg.accept.length > 1 ? 'Images, video or audio' : 'Image files';
  const folderHref = `${spBaseUrl()}/${CONFIG.SP_LIBRARY_NAME}/${ensureDraftId()}`;
  host.innerHTML = `<div class="box">
    <div class="box__head"><span class="box__conn"><span class="dot"></span>${isSharePoint() ? 'Connected to SharePoint' : 'SharePoint uploader (local preview)'}</span>
      <a class="link t-label" href="${esc(folderHref)}" target="_blank" rel="noopener noreferrer">Open folder in SharePoint ${icon('launch', 12)}</a></div>
    <div class="box__path" aria-label="Destination folder">${icon('folder', 16)}${path.map((p, i) => `${i ? '<i>/</i>' : ''}${i === path.length - 1 ? `<b>${esc(p)}</b>` : `<span>${esc(p)}</span>`}`).join('')}</div>
    <label class="drop ${full ? 'is-full' : ''}" data-drop="${key}">
      <input type="file" data-file-input="${key}" ${cfg.max > 1 ? 'multiple' : ''} accept="${cfg.accept.map(a => a + '/*').join(',')}" ${full ? 'disabled' : ''} aria-label="Upload ${esc(cfg.title)}">
      <span class="drop__icon">${picto('upload', 56, { grad: 'cyan' })}</span>
      <span class="drop__main">${full ? `Limit reached. Remove a file to add another.` : `Drag and drop ${cfg.max > 1 ? 'files' : 'a file'} here or <u>browse</u>`}</span>
      <span class="t-label">${types} · up to ${cfg.max} ${cfg.max === 1 ? 'file' : 'files'} · ${cfg.maxMB} MB each</span>
    </label>
    <div class="box__bar"><span>${uploaded(list).length} of ${cfg.max} uploaded${totalSize ? ' · ' + fmtSize(totalSize) : ''}</span></div>
    <ul class="files">${list.map(f => FileRow(key, f)).join('')}</ul>
  </div>`;
}

function fileState(f) {
  if (f.status === 'done') return `${stIcon('ok', 14)} ${isSharePoint() ? 'In SharePoint' : 'Staged locally'}`;
  if (f.status === 'error') return `${stIcon('err', 14)} ${esc(f.error || 'Upload failed')}`;
  return `Uploading ${f.progress || 0}%`;
}
function FileRow(key, f) {
  const k = kindOf(f.type);
  const thumb = f.thumb ? `<img src="${f.thumb}" alt="">` : icon(k === 'video' ? 'video' : k === 'audio' ? 'audio' : 'image', 24);
  return `<li class="file is-${f.status}" data-file="${f.id}">
    <button class="file__thumb" data-action="preview" data-key="${key}" data-id="${f.id}" aria-label="Preview ${esc(f.name)}">${thumb}${k === 'video' ? `<span class="file__play">${icon('play', 12)}</span>` : ''}</button>
    <div style="min-width:0"><div class="file__name" title="${esc(f.name)}">${esc(f.name)}</div>
      <div class="file__meta"><span>${fmtSize(f.size)}</span><span>${kindLabel[k] || 'File'}</span><span class="file__state">${fileState(f)}</span></div>
      ${f.status === 'uploading' ? `<div class="pbar pbar--sm"><div class="pbar__fill" style="width:${f.progress || 0}%;transition-duration:120ms"></div></div>` : ''}
      ${f.status === 'error' && !f.invalid ? `<div class="pbar pbar--sm pbar--error"><div class="pbar__fill" style="width:${f.progress || 0}%"></div></div>` : ''}</div>
    <div class="file__actions">
      ${f.status === 'error' && !f.invalid ? `<button class="btn btn--icon" data-action="retry" data-key="${key}" data-id="${f.id}" aria-label="Retry upload" title="Retry">${icon('retry', 16)}</button>` : ''}
      <button class="btn btn--icon" data-action="remove-file" data-key="${key}" data-id="${f.id}" aria-label="Remove ${esc(f.name)}" title="Remove">${icon(f.status === 'uploading' ? 'close' : 'trash', 16)}</button>
    </div></li>`;
}

async function startUpload(key, entry) {
  const file = localFiles.get(entry.id);
  if (!isSharePoint()) {
    // Local preview mode outside SharePoint
    entry.status = 'done'; entry.progress = 100;
    drawUploader(key); onChange();
    return;
  }
  if (!file) {
    entry.status = 'error'; entry.error = 'File reference lost — remove and re-add';
    drawUploader(key); save();
    return;
  }
  entry.status = 'uploading'; entry.progress = 0; entry.error = null;
  drawUploader(key);

  try {
    const digest = await getSpDigest();
    const folderUrl = spFolderRelUrl(key);
    await ensureSpFolder(folderUrl, digest);
    const fileName = safeSpName(file.name);
    const uploadUrl = `${spBaseUrl()}/_api/web/GetFolderByServerRelativeUrl('${encodeURIComponent(folderUrl)}')/Files/add(url='${encodeURIComponent(fileName)}',overwrite=true)`;

    await new Promise((resolve, reject) => {
      const xhr = new XMLHttpRequest();
      xhr.open('POST', uploadUrl, true);
      xhr.withCredentials = true;
      xhr.setRequestHeader('Accept', 'application/json;odata=nometadata');
      xhr.setRequestHeader('X-RequestDigest', digest);
      xhr.upload.onprogress = ev => {
        if (!ev.lengthComputable) return;
        const cur = state.form[key].find(x => x.id === entry.id);
        if (!cur || cur.status !== 'uploading') return;
        cur.progress = Math.round((ev.loaded / ev.total) * 100);
        const row = $(`[data-file="${cur.id}"]`);
        const bar = row && $('.pbar__fill', row);
        if (bar) { bar.style.width = cur.progress + '%'; $('.file__state', row).textContent = `Uploading ${cur.progress}%`; }
      };
      xhr.onload = () => {
        if (xhr.status >= 200 && xhr.status < 300) {
          try { const res = JSON.parse(xhr.responseText); entry.spUrl = res.ServerRelativeUrl || `${folderUrl}/${fileName}`; } catch (e) {}
          resolve();
        } else {
          reject(new Error(`SharePoint upload failed (${xhr.status})`));
        }
      };
      xhr.onerror = () => reject(new Error('Network error during SharePoint upload'));
      xhr.send(file);
    });

    const cur = state.form[key].find(x => x.id === entry.id);
    if (!cur) return;
    cur.status = 'done'; cur.progress = 100;
    drawUploader(key); onChange();
  } catch (err) {
    const cur = state.form[key].find(x => x.id === entry.id);
    if (!cur) return;
    cur.status = 'error'; cur.error = err.message || 'Upload failed';
    drawUploader(key); save();
    toast({ kind: 'error', title: 'Upload failed', sub: `${cur.name}: ${cur.error}` });
  }
}

async function addFiles(key, fileList) {
  const cfg = UPLOADERS[key], list = state.form[key];
  let room = cfg.max - list.filter(f => !f.invalid).length, skipped = 0;
  for (const file of [...fileList]) {
    const entry = { id: uid(), name: file.name, size: file.size, type: file.type, status: 'queued', progress: 0, thumb: null };
    if (!cfg.accept.includes(kindOf(file.type))) { Object.assign(entry, { status: 'error', invalid: true, error: 'File type not supported' }); list.push(entry); continue; }
    if (file.size > cfg.maxMB * 1e6) { Object.assign(entry, { status: 'error', invalid: true, error: `Larger than ${cfg.maxMB} MB` }); list.push(entry); continue; }
    if (room <= 0) { skipped++; continue; }
    room--; list.push(entry);
    localFiles.set(entry.id, file);
    blobs.set(entry.id, URL.createObjectURL(file));
    startUpload(key, entry);
    makeThumb(file, blobs.get(entry.id)).then(t => { if (t) { entry.thumb = t; drawUploader(key); refreshMeta(); save(); } });
  }
  if (skipped) toast({ kind: 'warning', title: `${skipped} ${skipped === 1 ? 'file was' : 'files were'} not added`, sub: `This story can hold ${cfg.max} ${cfg.max === 1 ? 'file' : 'files'} here.` });
  drawUploader(key); save();
}

// Small JPEG thumbnail (kept in the draft so previews survive a reload).
function makeThumb(file, url) {
  const draw = (src, w, h) => {
    const cv = document.createElement('canvas'); cv.width = 288; cv.height = 216;
    const s = Math.max(288 / w, 216 / h), dw = w * s, dh = h * s;
    cv.getContext('2d').drawImage(src, (288 - dw) / 2, (216 - dh) / 2, dw, dh);
    try { return cv.toDataURL('image/jpeg', .72); } catch (e) { return null; }
  };
  return new Promise(resolve => {
    const k = kindOf(file.type), bail = setTimeout(() => resolve(null), 4000);
    const done = v => { clearTimeout(bail); resolve(v); };
    if (k === 'image') { const img = new Image(); img.onload = () => done(draw(img, img.naturalWidth, img.naturalHeight)); img.onerror = () => done(null); img.src = url; }
    else if (k === 'video') {
      const v = document.createElement('video'); v.muted = true; v.preload = 'auto'; v.playsInline = true;
      v.onloadeddata = () => { v.currentTime = Math.min(1, (v.duration || 2) / 2); };
      v.onseeked = () => done(v.videoWidth ? draw(v, v.videoWidth, v.videoHeight) : null);
      v.onerror = () => done(null); v.src = url;
    } else done(null);
  });
}

function previewFile(key, id) {
  const f = state.form[key].find(x => x.id === id); if (!f) return;
  const k = kindOf(f.type), url = blobs.get(id) || f.spUrl;
  let media;
  if (url && k === 'image') media = `<img src="${url}" alt="${esc(f.name)}">`;
  else if (url && k === 'video') media = `<video src="${url}" controls playsinline></video>`;
  else if (url && k === 'audio') media = `<audio src="${url}" controls></audio>`;
  else if (f.thumb) media = `<img src="${f.thumb}" alt="${esc(f.name)}" style="width:100%">`;
  else media = `<div style="padding:3rem;color:#c6c6c6">${icon(k === 'video' ? 'video' : k === 'audio' ? 'audio' : 'image', 48)}</div>`;
  const note = url ? '' : 'The full-resolution original lives in SharePoint.';
  openModal({ label: `${kindLabel[k] || 'File'} · ${fmtSize(f.size)} · ${spPathParts(key).slice(-2).join(' / ')}`, title: f.name,
    body: `<div class="modal__media">${media}</div>${note ? `<p class="helper" style="margin-top:.75rem">${note}</p>` : ''}` });
}

/* 10. Events, router, init ================================================= */

document.addEventListener('click', e => {
  const a = e.target.closest('[data-action]');
  if (!$('#sidenav').hidden && (e.target.closest('.sidenav a') || e.target === $('#sidenav'))) toggleMenu(false);
  if (!a) return;
  const act = a.dataset.action;
  switch (act) {
    case 'menu': toggleMenu(); break;
    case 'theme':
      state.theme = state.theme === 'g100' ? 'white' : 'g100';
      document.documentElement.dataset.carbonTheme = state.theme; renderHeader(); save(); if (ui.view === 'overview') initHeroFx(); break;
    case 'goto':
      e.preventDefault();
      if (ui.view !== 'overview') { ui.pendingScroll = a.dataset.target; location.hash = '#/'; } else scrollToSection(a.dataset.target);
      break;
    case 'milestone-step': {
      const n = TIMELINE.length, i = TIMELINE.findIndex(m => m.id === ui.milestone);
      goMilestone(TIMELINE[(i + Number(a.dataset.dir) + n) % n].id); break;
    }
    case 'milestone-go': if (Number(a.dataset.id) !== ui.milestone) goMilestone(Number(a.dataset.id)); break;
    case 'step': goStep(Number(a.dataset.step)); break;
    case 'next': goStep(state.step + 1); break;
    case 'back': goStep(state.step - 1); break;
    case 'submit': submitStory(); break;
    case 'subtheme':
      state.form.subTheme = state.form.subTheme === a.dataset.val ? '' : a.dataset.val;
      $$('.chip').forEach(c => c.setAttribute('aria-pressed', String(c.dataset.val === state.form.subTheme))); onChange(); break;
    case 'focus-tag': if (e.target === a) $('#f-people').focus(); break;
    case 'tag-remove': state.form.people.splice(Number(a.dataset.i), 1); $('#taginput').innerHTML = TagInput(); $('#f-people').focus(); onChange(); break;
    case 'retry': { const f = state.form[a.dataset.key].find(x => x.id === a.dataset.id); if (f) { f.error = null; startUpload(a.dataset.key, f); } break; }
    case 'remove-file': {
      const k = a.dataset.key; state.form[k] = state.form[k].filter(x => x.id !== a.dataset.id);
      const u = blobs.get(a.dataset.id); if (u) { URL.revokeObjectURL(u); blobs.delete(a.dataset.id); }
      localFiles.delete(a.dataset.id);
      drawUploader(k); onChange(); break;
    }
    case 'preview': previewFile(a.dataset.key, a.dataset.id); break;
    case 'copy-payload': {
      const json = JSON.stringify(buildSubmissionPayload(), null, 2);
      if (navigator.clipboard) navigator.clipboard.writeText(json).then(() => toast({ kind: 'success', title: 'Submission JSON copied', sub: 'Saved to clipboard.' })).catch(() => toast({ kind: 'warning', title: 'Clipboard unavailable' }));
      break;
    }
    case 'confirm-submitted':
      closeModal();
      markSubmitted();
      location.hash = '#/';
      break;
    case 'modal-close': if (e.target === a || a.classList.contains('modal__x')) closeModal(); break;
  }
});

document.addEventListener('input', e => {
  const el = e.target, key = el.dataset && el.dataset.field;
  if (!key) return;
  state.form[key] = el.type === 'checkbox' ? el.checked : el.value;
  if (el.classList.contains('select__el')) el.classList.toggle('is-empty', !el.value);
  if (key === 'theme') state.form.subTheme = '';
  if (key === 'email') { const w = el.closest('.field'); if (w.classList.contains('is-invalid') && validEmail(el.value)) { w.classList.remove('is-invalid'); $('[data-helper="email"]').textContent = 'We only use this to follow up on this story.'; } }
  if ('rerender' in el.dataset) { save(); renderStep(0, true); } else onChange();
});
document.addEventListener('change', e => {
  const el = e.target;
  if (el.dataset && el.dataset.fileInput) { addFiles(el.dataset.fileInput, el.files); el.value = ''; }
});
document.addEventListener('focusout', e => {
  const el = e.target;
  if (el.dataset && el.dataset.field === 'email' && has(el.value) && !validEmail(el.value)) {
    el.closest('.field').classList.add('is-invalid'); $('[data-helper="email"]').textContent = 'This does not look like a complete email address, for example name@ibm.com.';
  }
  if (el.id === 'f-people' && has(el.value)) { const v = el.value; el.value = ''; const refocus = false; state.form.people.includes(v.trim()) || (state.form.people.push(v.replace(/,/g, '').trim()), onChange(), !refocus && ($('#taginput').innerHTML = TagInput())); }
});
document.addEventListener('keydown', e => {
  if ((e.key === 'Enter' || e.key === ' ') && e.target.matches && e.target.matches('[role="link"][data-action]')) { e.preventDefault(); e.target.dispatchEvent(new MouseEvent('click', { bubbles: true })); }
  if (e.key === 'Escape') { if ($('.modal')) closeModal(); else if (!$('#sidenav').hidden) toggleMenu(false); }
  if (e.target.id === 'f-people') {
    if (e.key === 'Enter' || e.key === ',') { e.preventDefault(); addPerson(e.target.value); }
    else if (e.key === 'Backspace' && !e.target.value && state.form.people.length) { state.form.people.pop(); $('#taginput').innerHTML = TagInput(); $('#f-people').focus(); onChange(); }
  }
});
['dragenter', 'dragover'].forEach(t => document.addEventListener(t, e => { const d = e.target.closest && e.target.closest('[data-drop]'); if (d) { e.preventDefault(); d.classList.add('is-over'); } }));
document.addEventListener('dragleave', e => { const d = e.target.closest && e.target.closest('[data-drop]'); if (d && !d.contains(e.relatedTarget)) d.classList.remove('is-over'); });
document.addEventListener('drop', e => {
  const d = e.target.closest && e.target.closest('[data-drop]'); if (!d) return;
  e.preventDefault(); d.classList.remove('is-over');
  if (!d.classList.contains('is-full') && e.dataTransfer && e.dataTransfer.files.length) addFiles(d.dataset.drop, e.dataTransfer.files);
});

function route() {
  const h = location.hash.replace(/^#\/?/, '');
  ui.view = h.startsWith('submit') ? 'submit' : 'overview';
  $('#sidenav').hidden = true; renderHeader();
  if (fxStop) { fxStop(); fxStop = null; }
  if (ui.view === 'submit') renderSubmit(); else renderOverview();
  if (!ui.pendingScroll) window.scrollTo(0, 0);
}
window.addEventListener('hashchange', route);

load();
loadPictos();
document.documentElement.dataset.carbonTheme = state.theme;
route();
loadSummary();
})();

</script>
</body>
</html>
