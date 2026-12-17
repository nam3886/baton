---
type: regex
target:
  source: file
  path: AGENTS.md
pattern: 'Fast[^\n]*pre-push[^\n]*:\s*(?!none)[^\n]*pytest(?![^\n]*(-m |ruff|lint))'
match: not_contains
---
