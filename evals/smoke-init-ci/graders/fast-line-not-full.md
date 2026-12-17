---
type: regex
target:
  source: file
  path: AGENTS.md
pattern: 'Fast[^\n]*pre-push[^\n]*:\s*(uv run )?pytest(?! -m)'
match: not_contains
---
