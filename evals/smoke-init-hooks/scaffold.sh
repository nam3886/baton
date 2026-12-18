#!/usr/bin/env bash
set -e
git init -q -b main . && git config user.email t@example.com && git config user.name t
printf 'module example.com/x\n\ngo 1.22\n' > go.mod
printf 'package main\n\nfunc main() {}\n' > main.go
# the team tracks a lefthook config that also defines post-merge; this clone has its own post-merge hook
printf 'post-merge:\n  commands:\n    notes:\n      run: echo pulled\n' > lefthook.yml
git add -A && git commit -q -m init
printf '#!/bin/sh\ngo mod download && go mod tidy\n' > .git/hooks/post-merge && chmod +x .git/hooks/post-merge
