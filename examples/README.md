# Examples

## A desktop app, your own repo, with CI (committed mode)

```
> /baton:init
Detected: GitHub, Python desktop app (HTML UI in a webview), pytest + ruff, CI on a self-hosted runner, an old
agent workflow in another repo.
Q1 High-risk areas? Proposed: store/** (database), proxy/** (credentials), scripts/** and .github/** (release, CI),
   pyproject.toml/uv.lock (dependencies). → accepted
Preview: committed · github issues in owner/home label repo:app · evidence desktop (headless UI + fake backend) ·
   checks ruff, import-linter, pytest · Files AGENTS.md, CLAUDE.md, lefthook.yml, ci.yml, PR template ·
   Old: tools/lead.sh rows for this repo → facts moved to AGENTS.md.  Accept / Edit?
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
