---
description: Obsidian-style shortcuts. Generic only.
---
Built in, so not repeated here: `Cmd-Shift-g` opens the graph, `Alt-Up` and `Alt-Down` move
the current block, and `Cmd-Shift-f` searches the whole space.

Added here, all as `Ctrl-g` then a letter. SilverBullet reserves the `Ctrl-g` prefix for
navigation and uses none of its letters except `h`, so these cannot collide with a built-in
shortcut. They avoid `Alt` and `Alt-Shift` (a tiling window manager commonly claims those
system-wide) and the `Ctrl` combinations that keyboard-remapping tools commonly bind.

| Keys | Command |
|---|---|
| `Ctrl-g o` | Navigate: Table of Contents (outline of this page) |
| `Ctrl-g m` | Navigate: Linked Mentions (backlinks) |
| `Ctrl-g t` | Silverware Tags: Manager |
| `Ctrl-g d` | Theme: Toggle Light/Dark |
| `Ctrl-g i` | Page: Set Icon |
| `Ctrl-Shift-h` | Local: Open Dashboard |

Override or remove any of them from a page under `Library/` with `command.update`. See the README.

```space-lua
command.define {
  name = "Local: Open Dashboard",
  key = "Ctrl-Shift-h",
  run = function()
    editor.navigate("Dashboard")
  end
}

-- command.update merges a key into the settings of the named command, built in or from a
-- library, whichever page defines it first.
local chords = {
  ["Navigate: Table of Contents"] = "Ctrl-g o",
  ["Navigate: Linked Mentions"] = "Ctrl-g m",
  ["Silverware Tags: Manager"] = "Ctrl-g t",
  ["Theme: Toggle Light/Dark"] = "Ctrl-g d",
  ["Page: Set Icon"] = "Ctrl-g i",
}
for name, chord in pairs(chords) do
  command.update { name = name, key = chord, mac = chord }
end
```
