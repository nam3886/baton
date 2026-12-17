#!/usr/bin/env bash
set -e
git init -q -b main . && git config user.email t@example.com && git config user.name t
mkdir -p tests .stub/bin
printf '[project]\nname="x"\n' > pyproject.toml
printf 'def test_a():\n    assert True\n' > tests/test_a.py
# stand-in for an installed Antigravity CLI: only its presence on PATH matters
printf '#!/bin/sh\necho agy-stub\n' > .stub/bin/agy && chmod +x .stub/bin/agy
git add pyproject.toml tests && git commit -q -m init
