#!/usr/bin/env bash
set -e
git init -q -b main . && git config user.email t@example.com && git config user.name t
mkdir -p .github/workflows tests
printf '[project]\nname="x"\n[tool.pytest.ini_options]\naddopts="-q"\n' > pyproject.toml
printf 'def test_a():\n    assert True\n' > tests/test_a.py
printf 'name: ci\non: [pull_request]\njobs:\n  t:\n    runs-on: ubuntu-latest\n    steps:\n      - uses: actions/checkout@v4\n      - run: pytest\n' > .github/workflows/ci.yml
git add -A && git commit -q -m init
