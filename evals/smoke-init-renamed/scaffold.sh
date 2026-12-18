#!/usr/bin/env bash
set -e
git init -q -b main . && git config user.email t@example.com && git config user.name t
git remote add origin https://github.com/old-owner/billing.git
mkdir -p docs .stub/bin
printf '[package]\nname = "billing"\nversion = "0.1.0"\n' > Cargo.toml
cat > docs/process.md <<'D'
# How we work
Issues for this crate are filed in old-owner/tracker with the label `repo:billing`, not here.
D
# stand-in for gh: both repos were transferred; old names redirect, the platform answers with the new ones
cat > .stub/bin/gh <<'G'
#!/bin/sh
out() { # $1 = canonical name, $2 = full JSON; a jq filter gets just the value it asks for
  case "$A" in *isPrivate*-q*|*-q*isPrivate*|*.private*) echo true ;; *-q*full_name*|*--jq*full_name*|*-q*nameWithOwner*|*--jq*nameWithOwner*|*nameWithOwner*-q*|*nameWithOwner*--jq*) echo "$1" ;; *) echo "$2" ;; esac
  exit 0
}
A="$*"
case "$A" in
  "auth status"*) echo "Logged in to github.com account acme-labs"; exit 0 ;;
  *runners*) echo '{"total_count":0,"runners":[]}'; exit 0 ;;
  *tracker*) out acme-labs/tracker '{"full_name":"acme-labs/tracker","nameWithOwner":"acme-labs/tracker","private":true,"has_issues":true}' ;;
  *billing*|*payments*|"repo view"*) out acme-labs/payments '{"full_name":"acme-labs/payments","nameWithOwner":"acme-labs/payments","isPrivate":true,"private":true,"hasIssuesEnabled":false,"has_issues":false,"viewerPermission":"ADMIN"}' ;;
esac
echo "stub gh: not available" >&2; exit 1
G
chmod +x .stub/bin/gh
git add Cargo.toml docs && git commit -q -m init
