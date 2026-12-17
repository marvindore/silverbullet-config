---
tags: meta/theme
displayName: Studio Dark
description: Calm, Notion-like dark theme with a violet accent.
scheme: dark
counterpart: "[[Library/Local/Themes/Studio/Light]]"
fonts:
  editor: inter
  code: ia-writer-mono
  editorSize: 16
---
Studio, dark. Palette only. Shared shape and spacing are on [[Library/Local/Themes/Studio]].

```space-style
html {
  /* Base palette */
  --root-background-color: #151518;
  --root-color: #ececf0;
  --subtle-color: #a0a0ab;
  --subtle-background-color: rgba(255, 255, 255, 0.06);
  --ui-surface-border-color: #2e2e36;
  --meta-color: #7f7f8c;
  --meta-subtle-color: #6a6a76;

  /* Accent */
  --ui-accent-color: #a78bfa;
  --ui-accent-contrast-color: #1a1033;
  --link-missing-color: #e0a15a;
  --highlight-color: rgba(255, 213, 0, 0.26);

  /* Surfaces */
  --panel-background-color: #1b1b20;
  --editor-table-head-background-color: #22222a;
  --editor-table-even-background-color: #19191d;

  /* Soft Notion-style callout tones */
  --tone-success: #7bd3a0;
  --tone-success-soft: #1d2b24;
  --tone-warning: #e8b45f;
  --tone-warning-soft: #2e2719;
  --tone-danger: #f08a93;
  --tone-danger-soft: #331f22;
  --tone-info: #8ab4ff;
  --tone-info-soft: #1c2733;

  /* Code */
  --editor-code-variable-color: #9ccfff;
  --editor-code-typename-color: #6ee7b7;
  --editor-code-string-color: #f5b97a;
  --editor-code-number-color: #c4a7ff;
  --editor-code-atom-color: #ff9ac1;
}
```
