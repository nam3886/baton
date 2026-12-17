---
type: regex
target:
  source: file
  path: .github/workflows/ci.yml
pattern: 'run: pytest\n'
match: contains
---
