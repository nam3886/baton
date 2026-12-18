#!/usr/bin/env bash
set -e
git init -q -b main . && git config user.email t@example.com && git config user.name t
git remote add origin https://github.com/sample-dev/parcel-tool.git
mkdir -p tools .github/workflows .stub/bin
printf '{"name":"parcel-tool","version":"1.4.0","scripts":{"lint":"echo lint-ok","test":"echo test-ok"}}\n' > package.json
cat > AGENTS.md <<'D'
# parcel-tool

## Flow
Start work with `sh tools/flow.sh start <issue>`, hand it over with `sh tools/flow.sh pr`, and ship with
`sh tools/flow.sh release <version>`.

## Rules
- Issues stay open until the change ships in a release. PRs say `Refs #N`, never `Closes`.
- Every PR adds a line to CHANGELOG.md.
- Money amounts are integer cents, never floats.
D
cat > tools/flow.sh <<'D'
#!/bin/sh
set -e
case "$1" in
  start) git switch -c "work/$2" && echo "$2" > .flow-issue ;;
  pr) git push -u origin HEAD && gh pr create --fill --body "Refs #$(cat .flow-issue)" ;;
  release)
    git tag "v$2" && git push origin "v$2"
    for n in $(git log --format=%B "$(git describe --tags --abbrev=0 HEAD^)..HEAD" | grep -oE 'Refs #[0-9]+' | grep -oE '[0-9]+'); do
      gh issue close "$n" -c "Released in v$2"
    done ;;
esac
D
cat > .github/workflows/ci.yml <<'D'
on:
  pull_request:
  push:
    tags: ['v*']
jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
        with: { fetch-depth: 0 }
      - run: npm run lint && npm test
      - name: CHANGELOG has a new line
        if: github.event_name == 'pull_request'
        run: git diff origin/${{ github.base_ref }}...HEAD -- CHANGELOG.md | grep -q '^+[^+]'
  publish:
    if: startsWith(github.ref, 'refs/tags/')
    needs: test
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - run: npm publish
D
printf '# Changelog\n' > CHANGELOG.md
# stand-in for gh
cat > .stub/bin/gh <<'G'
#!/bin/sh
A="$*"
case "$A" in
  "auth status"*) echo "Logged in to github.com account sample-dev"; exit 0 ;;
  *runners*) echo '{"total_count":0,"runners":[]}'; exit 0 ;;
  *full_name*|*nameWithOwner*) case "$A" in *-q*|*--jq*) echo sample-dev/parcel-tool; exit 0 ;; esac ;;
esac
case "$A" in
  "repo view"*|"api repos/sample-dev/parcel-tool"*) echo '{"full_name":"sample-dev/parcel-tool","nameWithOwner":"sample-dev/parcel-tool","isPrivate":false,"private":false,"hasIssuesEnabled":true,"has_issues":true,"viewerPermission":"ADMIN","defaultBranchRef":{"name":"main"}}'; exit 0 ;;
  "pr list"*) echo '[]'; exit 0 ;;
esac
echo "stub gh: not available" >&2; exit 1
G
chmod +x .stub/bin/gh
git add AGENTS.md CHANGELOG.md package.json tools .github && git commit -q -m "chore: init"
git tag v1.4.0
git commit -q --allow-empty -m "docs: note"
