# Examples

## A command-line tool, your own repo, with CI (committed mode)

```
> /baton:init
Detected: GitHub, Go CLI, go vet + go test, CI on hosted runners, `make release` pushes main.
Q1 High-risk areas? Proposed: internal/auth/** (credentials), .github/** and Makefile (release, CI),
   go.mod/go.sum (dependencies). → accepted
Preview: committed · github issues · evidence logs (test output) · checks go vet, go test ·
   Files AGENTS.md, CLAUDE.md, lefthook.yml, ci.yml, PR template ·
   Direct pushes: Makefile:12 `git push origin main --tags` → bump through a PR, push only the tag.  Accept / Edit?
> accept
```

## A company web repo you may not change (local-only)

```
> /baton:init
Detected: GitLab (glab logged in), Next.js, pnpm lint/test, pipeline owned by the platform team.
Q1 High-risk areas? → auth/**, payments/**
Preview: local-only (AGENTS.md, CLAUDE.md, lefthook-local.yml in .git/info/exclude; pipeline untouched) ·
   evidence web (Playwright screenshots) · Accept / Edit?
```

## Doing work

```
> Add a bulk "disable" button to the settings page
Issue #42 created and claimed · branch feat/42-bulk-disable · worktree ../app.wt/42-bulk-disable
Checks green (ruff, pytest 2 new tests) · before/after screenshots attached · PR #57 (normal risk) merged at a1b2c3d
Cleaned up: branch, worktree. Token: 41k/9k/1.2M.
```
