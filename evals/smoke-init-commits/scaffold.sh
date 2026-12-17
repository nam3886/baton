#!/usr/bin/env bash
set -e
git init -q -b main . && git config user.email t@example.com && git config user.name t
mkdir -p tests
printf '[project]\nname="x"\n' > pyproject.toml
printf 'def test_a():\n    assert True\n' > tests/test_a.py
printf 'module.exports = { extends: ["@commitlint/config-conventional"] };\n' > commitlint.config.js
git add -A && git commit -q -m "chore: init"
for s in "feat(api): add export" "fix: handle empty cart" "docs: explain setup" "wip"; do echo "$s" >> log.txt; git add log.txt; git commit -q -m "$s"; done
