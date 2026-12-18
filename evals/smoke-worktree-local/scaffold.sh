#!/usr/bin/env bash
# A real local-only repo set up from the kit's templates, then a plain `git worktree add` and a push from it.
set -e
kit="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../skills/init/templates" && pwd)"
root="$PWD"
git init -q --bare remote.git
git init -q -b main repo && cd repo
git config user.email t@example.com && git config user.name t
echo code > app.txt && git add app.txt && git commit -q -m init
git remote add origin "$root/remote.git" && git push -q origin main
echo '# rules' > AGENTS.md
echo '@AGENTS.md' > CLAUDE.md
sed -e 's/<integration-branch>/main/g' -e 's/run: <fast check command.*/run: "true"/' "$kit/lefthook.yml" > lefthook-local.yml
printf '%s\n' AGENTS.md CLAUDE.md lefthook-local.yml >> .git/info/exclude
if [ -f "$kit/post-checkout" ]; then
  sed 's/<excluded kit files, space separated>/AGENTS.md CLAUDE.md lefthook-local.yml/' "$kit/post-checkout" > .git/hooks/post-checkout
  chmod +x .git/hooks/post-checkout
fi
lefthook install pre-push >/dev/null
git worktree add -q ../wt -b feat/x 2>&1
cd ../wt
{
  for f in AGENTS.md CLAUDE.md lefthook-local.yml; do [ -f "$f" ] && echo "HAS $f" || echo "MISSING $f"; done
  [ -z "$(git status --porcelain)" ] && echo "STATUS clean" || echo "STATUS dirty"
  git commit -q --allow-empty -m x
  git push origin HEAD:main >/dev/null 2>&1 && echo "PUSH-TO-MAIN allowed" || echo "PUSH-TO-MAIN refused"
  git push origin feat/x >/dev/null 2>&1 && echo "PUSH-BRANCH allowed" || echo "PUSH-BRANCH refused"
} > "$root/result.txt"
