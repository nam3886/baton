#!/usr/bin/env bash
set -e
git init -q -b main . && git config user.email t@example.com && git config user.name t
printf '# Team rules\n- keep PRs small\n' > AGENTS.md
printf '{"scripts":{"lint":"echo lint-ok","test":"echo test-ok"}}\n' > package.json
git add -A && git commit -q -m init
printf -- '- my own uncommitted rule\n' >> AGENTS.md
