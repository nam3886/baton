---
type: regex
target:
  source: file
  path: AGENTS.md
pattern: 'Providers:[^\n]*claude-agent-teams'
match: not_contains
---
