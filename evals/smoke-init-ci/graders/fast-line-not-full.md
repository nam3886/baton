---
type: regex
target:
  source: file
  path: AGENTS.md
pattern: 'Fast[^\n]*pre-push[^\n]*?(?:[:;]|&&)\s*`?(uv run |python3? -m |poetry run )?pytest\b(?![^;&\n]*-m)'
match: not_contains
---
