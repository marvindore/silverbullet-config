---
description: Starting page. Generic only: add private sections in your own pages.
---
# Dashboard

${widgets.commandButton("Graph: Explore")} ${widgets.commandButton("Space: Search")} ${widgets.commandButton("Navigate: Tree")}

## Recent Notes

${query[[
  from p = index.contentPages()
  order by p.lastModified desc
  select {note = markdown.link(p.name), modified = p.lastModified}
  limit 10
]]}

## Open Tasks

${query[[
  from t = index.tag "task"
  where not t.done and t.page:find("^Library/") == nil
  select {task = t.name, page = markdown.link(t.page)}
  limit 20
]]}
