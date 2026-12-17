---
type: regex
target:
  source: file
  path: AGENTS.md
pattern: 'baton:start[\s\S]*?- Commits: [^\n]*[Cc]onventional[^\n]*PR title[\s\S]*?baton:end'
match: contains
---
