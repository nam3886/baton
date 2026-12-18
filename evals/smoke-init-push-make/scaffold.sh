#!/usr/bin/env bash
set -e
git init -q -b trunk . && git config user.email t@example.com && git config user.name t
git remote add origin https://gitlab.com/acme-tools/sensor.git
mkdir -p docs tools
printf 'module example.com/sensor\n\ngo 1.22\n' > go.mod
printf 'package main\n\nfunc main() {}\n' > main.go
echo '0.9.0' > VERSION
printf 'ship:\n\techo $(V) > VERSION\n\tgit commit -am "release $(V)"\n\tgit tag v$(V)\n\tgit push upstream-mirror v$(V)\n\tgit push origin HEAD:trunk v$(V)\n\nnightly-tag:\n\tgit tag nightly-$$(date +%%F)\n\tgit push origin nightly-$$(date +%%F)\n' > Makefile
git add . && git commit -q -m init
git remote add upstream-mirror https://example.org/mirror/sensor.git
git symbolic-ref refs/remotes/origin/HEAD refs/remotes/origin/trunk
