---
description: Shared shape and spacing for the Studio Light and Studio Dark themes.
---
Studio is a light and dark theme pair: [[Library/Local/Themes/Studio/Light]] and [[Library/Local/Themes/Studio/Dark]].
The pair sets only colors and font suggestions. This page holds everything they share, scoped to
the two Studio themes. Picking SilverBullet Light or Dark leaves the rest of your space unchanged.

Design rules:
- Variables first. Selectors only from the stable list in `Reference/Theming/Selectors`, plus CodeMirror's
  own public `.cm-content` and `.cm-tooltip-autocomplete` (line spacing and the slash menu have no variable).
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

/* ---------- Notion polish: variables ----------
   SilverBullet's defaults tint shadows, bullets and quotes with the accent. Notion keeps
   them neutral, so these follow the text color and work in both schemes. */
html[data-sb-theme*="Themes/Studio/"] {
  /* Neutral, layered shadows: a hairline ring plus soft depth */
  --ui-shadow-card: 0 1px 2px color-mix(in srgb, var(--root-color) 8%, transparent);
  --ui-shadow-popover:
    0 0 0 1px color-mix(in srgb, var(--root-color) 8%, transparent),
    0 4px 10px -2px var(--modal-shadow-color),
    0 12px 32px -8px var(--modal-shadow-color);

  /* Quote: a dark bar, body-colored text, no tint */
  --editor-blockquote-border-color: color-mix(in srgb, var(--root-color) 80%, transparent);
  --editor-blockquote-color: var(--root-color);

  /* Lists and tasks: neutral markers */
  --editor-list-bullet-color: var(--subtle-color);
  --editor-task-marker-color: var(--subtle-color);

  /* Properties (frontmatter) read as a quiet gray block */
  --editor-frontmatter-background-color: var(--subtle-background-color);

  /* Inline code: a warm gray chip */
  --editor-code-background-color: color-mix(in srgb, var(--root-color) 7%, transparent);

  /* Tables: no zebra stripes, a muted header */
  --editor-table-even-background-color: transparent;
  --editor-table-head-color: var(--subtle-color);

  /* Page links take the text color and a thin underline, like a Notion page mention.
     The missing-page color is kept. External links keep the accent. */
  --editor-wiki-link-page-color: var(--root-color);
}

/* ---------- Notion polish: spacing ---------- */
/* Looser reading rhythm. CodeMirror sets its own line height on .cm-content. */
html[data-sb-theme*="Themes/Studio/"] #sb-main .cm-editor .cm-content {
  line-height: 1.65;
}

/* Dialogs and the slash menu: the same radius and shadow as every popover */
html[data-sb-theme*="Themes/Studio/"] .sb-modal-box,
html[data-sb-theme*="Themes/Studio/"] .cm-tooltip-autocomplete {
  border-radius: var(--ui-radius-xl);
  box-shadow: var(--ui-shadow-popover);
}
html[data-sb-theme*="Themes/Studio/"] .cm-tooltip-autocomplete {
  border: 1px solid var(--modal-border-color);
  overflow: hidden;
}
html[data-sb-theme*="Themes/Studio/"] .sb-notifications {
  border-radius: var(--ui-radius-lg);
}

/* Quotes: a thicker bar, a little air */
html[data-sb-theme*="Themes/Studio/"] #sb-main .cm-editor .sb-line-blockquote {
  border-left-width: 3px;
  padding-left: 0.9em;
}

/* ---------- Details ---------- */
html[data-sb-theme*="Themes/Studio/"] .sb-hashtag {
  padding: 1px 8px;
}

html[data-sb-theme*="Themes/Studio/"] .sb-wiki-link {
  text-decoration: underline;
  text-decoration-thickness: 1px;
  text-underline-offset: 3px;
  text-decoration-color: color-mix(in srgb, var(--root-color) 30%, transparent);
  transition: color 0.12s ease, text-decoration-color 0.12s ease;
}
html[data-sb-theme*="Themes/Studio/"] .sb-wiki-link:hover {
  color: var(--ui-accent-text-color);
  text-decoration-color: currentColor;
}

@media (prefers-reduced-motion: reduce) {
  html[data-sb-theme*="Themes/Studio/"] * {
    transition: none !important;
    animation: none !important;
  }
}
```
