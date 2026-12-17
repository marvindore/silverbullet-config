---
tags: meta/theme
displayName: Studio Light
description: Calm, Notion-like light theme with a violet accent.
scheme: light
counterpart: "[[Library/Local/Themes/Studio/Dark]]"
fonts:
  editor: inter
  code: ia-writer-mono
  editorSize: 16
---
Studio, light. Palette only. Shared shape and spacing are on [[Library/Local/Themes/Studio]].

```space-style
html {
  /* Base palette */
  --root-background-color: #ffffff;
  --root-color: #37352f;
  --subtle-color: #6b6964;
  --subtle-background-color: rgba(55, 53, 47, 0.06);
  --ui-surface-border-color: #e9e8e4;
  --meta-color: #9a978f;
  --meta-subtle-color: #b4b1a9;

  /* Accent */
  --ui-accent-color: #5b3fd9;
  --ui-accent-contrast-color: #ffffff;
  --link-missing-color: #b45309;
  --highlight-color: rgba(255, 212, 0, 0.32);

  /* Surfaces */
  --panel-background-color: #f7f7f5;
  --editor-table-head-background-color: #f4f3f0;
  --editor-table-even-background-color: #fafaf8;

  /* Soft Notion-style callout tones */
  --tone-success: #1f6b44;
  --tone-success-soft: #edf3ec;
  --tone-warning: #8a5a00;
  --tone-warning-soft: #fbf3db;
  --tone-danger: #b4232f;
  --tone-danger-soft: #fdebec;
  --tone-info: #1d5a8c;
  --tone-info-soft: #e7f3f8;

  /* Code */
  --editor-code-variable-color: #0b5fa5;
  --editor-code-typename-color: #0f7b57;
  --editor-code-string-color: #9a4d00;
  --editor-code-number-color: #6d35c9;
  --editor-code-atom-color: #b4236e;
}
```
