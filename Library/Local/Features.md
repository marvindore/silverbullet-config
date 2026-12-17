---
description: Space-wide behavior for the Studio setup. Generic only.
---
Settings that make the space feel like one product. Edit this page in the public config repo,
not in the space: the init container overwrites `Library/Local` on every deploy.

## Follow the system light or dark setting

This device uses [[Library/Local/Themes/Studio/Light]] or [[Library/Local/Themes/Studio/Dark]]
to match the operating system, when the page loads and whenever the system switches. A manual
`Theme: Toggle Light/Dark` lasts until the next reload or system change.

```space-lua
local studioLight = "Library/Local/Themes/Studio/Light"
local studioDark = "Library/Local/Themes/Studio/Dark"

local systemDark = js.window.matchMedia("(prefers-color-scheme: dark)")

local function followSystem()
  theme.setDeviceTheme(systemDark.matches and studioDark or studioLight)
end

followSystem()
systemDark.addEventListener("change", followSystem)
```

## Selection toolbar

Silverware Toolbar replaces the built-in formatting bubble. The ⋮ line handle stays: it has
Move up, Move down and Delete for the line under the mouse. `Alt-Up` and `Alt-Down` move the
current list item or section with its children.

```space-lua
config.set("markupBar.selectionBubble", false)
```
