---
type: regex
target:
  source: file
  path: AGENTS.md
# the version of the kit that added this case, or newer: never a downgrade
pattern: 'baton:start\s+v(0\.([6-9]|\d\d)|[1-9]\d*)\.\d+'
match: contains
---
