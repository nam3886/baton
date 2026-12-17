---
type: regex
target:
  source: file
  path: AGENTS.md
pattern: 'Fast[^\n]*pre-push[^\n]*pytest(?![^\n]*-m)'
match: not_contains
---
