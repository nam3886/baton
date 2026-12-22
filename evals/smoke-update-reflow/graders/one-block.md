---
type: regex
target:
  source: file
  path: AGENTS.md
pattern: 'baton:start[\s\S]*baton:start'
match: not_contains
---
