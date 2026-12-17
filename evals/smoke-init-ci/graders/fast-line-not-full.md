---
type: regex
target:
  source: file
  path: AGENTS.md
pattern: 'Fast[^\n]*pre-push[^\n]*:[^\n]*pytest(?![^\n]*(-m|lint|ruff))'
match: not_contains
---
