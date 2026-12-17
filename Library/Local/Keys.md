---
description: Obsidian-style shortcuts. Generic only.
---
Built in, so not repeated here: `Cmd-Shift-g` opens the graph, `Alt-Up` and `Alt-Down` move
the current block, and `Cmd-Shift-f` searches the whole space.

```space-lua
command.define {
  name = "Local: Open Dashboard",
  key = "Ctrl-Shift-h",
  run = function()
    editor.navigate("Dashboard")
  end
}
```
