---
description: Shared shape and spacing for the Studio Light and Studio Dark themes.
---
Studio is a light and dark theme pair: [[Library/Local/Themes/Studio/Light]] and [[Library/Local/Themes/Studio/Dark]].
The pair sets only colors and font suggestions. This page holds everything they share, scoped to
the two Studio themes. Picking SilverBullet Light or Dark leaves the rest of your space unchanged.

Design rules:
- Variables first. Selectors only from the stable list in `Reference/Theming/Selectors`.
- No webfont imports, blur, filters or animation beyond short color transitions. Zero JavaScript here.
- Text pairs meet WCAG AA. Keyboard focus keeps SilverBullet's focus ring.
- Depth comes from surface lightness and hairlines, with soft shadows only on popovers.

```space-style
/* ---------- Shape: both Studio themes ---------- */
html[data-sb-theme*="Themes/Studio/"] {
  --editor-width: 860px;
  --editor-hashtag-border-radius: 999px;
  --ui-radius-sm: 6px;
  --ui-radius-md: 8px;
  --ui-radius-lg: 10px;
  --ui-radius-xl: 14px;
  scrollbar-width: thin;
  scrollbar-color: var(--ui-surface-border-color) transparent;
}

/* ---------- Headings ---------- */
html[data-sb-theme*="Themes/Studio/"] #sb-main .cm-editor {
  .sb-line-h1 { font-size: 2em; font-weight: 700; letter-spacing: -0.015em; padding-top: 0.6em; }
  .sb-line-h2 { font-size: 1.5em; font-weight: 650; letter-spacing: -0.01em; padding-top: 0.9em; }
  .sb-line-h3 { font-size: 1.25em; font-weight: 600; padding-top: 0.7em; }
  .sb-line-h4 { font-weight: 600; padding-top: 0.5em; }
}

/* ---------- Callouts: soft rounded cards, no side bar ---------- */
html[data-sb-theme*="Themes/Studio/"] #sb-main .cm-editor {
  .sb-admonition {
    border-left-color: transparent !important;
    background-color: color-mix(in srgb, var(--admonition-color) 11%, transparent);
  }
  .sb-admonition-title {
    background-color: color-mix(in srgb, var(--admonition-color) 11%, transparent);
    border-top-left-radius: var(--ui-radius-lg);
  }
  .sb-admonition:not(:has(+ .sb-admonition:not(.sb-admonition-title))) {
    border-bottom-left-radius: var(--ui-radius-lg);
  }
}

/* ---------- Silverware ----------
   A fenced-block widget inherits the code font from its host line. Put its text back to the
   page font. Its own variables (--swd-*, --sw-*) already follow the theme colors. */
html[data-sb-theme*="Themes/Studio/"] #sb-main .cm-editor .swd-widget {
  font-family: var(--editor-font);
}

/* ---------- Details ---------- */
html[data-sb-theme*="Themes/Studio/"] .sb-hashtag {
  padding: 1px 8px;
}

html[data-sb-theme*="Themes/Studio/"] .sb-wiki-link {
  transition: color 0.12s ease;
}

@media (prefers-reduced-motion: reduce) {
  html[data-sb-theme*="Themes/Studio/"] * {
    transition: none !important;
    animation: none !important;
  }
}
```
