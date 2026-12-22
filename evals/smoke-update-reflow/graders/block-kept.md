---
type: regex
target:
  source: file
  path: AGENTS.md
pattern: 'baton:start[\s\S]*Integration branch: main[\s\S]*baton:end'
match: contains
---
