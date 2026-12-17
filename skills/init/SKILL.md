---
name: init
description: Set up baton in a repo for the first time. Detects platform, app type, tests, CI and any old workflow files, asks at most two questions, shows one preview to accept or edit, then writes AGENTS.md, CLAUDE.md, lefthook config and (if wanted) CI and PR template. Use when the user says "set up baton", "init baton", or runs /baton:init.
---

# baton:init

Goal: after this, the user can say "do X" in this repo and `baton:work` takes it to a merged PR. Keep it short: detect,
ask at most two questions, show one preview, write, try, report.

Reply in the language from the user config (below), or the user's language if there is none.

## 1. Detect (no questions)

Read, do not guess. Note each finding for the preview.

- **Git**: is this a git repo? No → offer `git init` in the preview. Submodules (`.gitmodules`): baton works per repo;
  note them. Monorepo (several packages, workspaces): one AGENTS.md at the root, per-package test commands.
- **Platform**: `git remote -v`. github.com → `references/platform/github.md` (from the `work` skill folder, see paths
  below); gitlab → `gitlab.md`; anything else or no remote → `local.md` (git-bug). Check the CLI is installed and
  logged in (`gh auth status`, `glab auth status`); missing → local mode for issues, say so.
- **Write access**: can the user push branches here? (`gh repo view --json viewerPermission`.) A fork without write
  access → PRs go from the fork. Note it.
- **Ownership**: the user's own repo, or a company/shared repo? Signals: owner is an org the user does not own,
  CODEOWNERS, protected pipelines, other active committers (`git shortlog -sn --since=90.days`). Shared or company →
  default **local-only** (nothing committed, nothing in the pipeline changed).
- **App type → evidence**: read the code, then pick one file from `references/evidence/`: web (also browser
  extensions, Electron) · desktop · mobile · game · logs (CLI, API, library) · manual (hardware, non-code repos).
- **Tests and checks**: the commands that exist (package scripts, Makefile, pyproject, go test, cargo test...),
  linters, type checkers, an architecture-rule tool for the language (import-linter, dependency-cruiser,
  ArchUnit, go-arch-lint...). No tests at all → plan one smoke test and say "tighten later".
- **CI**: `.github/workflows`, `.gitlab-ci.yml`, other. Note where it runs (hosted, self-hosted labels). A public repo
  must not use self-hosted runners for pull requests from forks; say so if you see it.
- **Old workflow files**: agent or process docs and scripts that baton replaces: old AGENTS.md/CLAUDE.md sections,
  `.cursorrules`, `.github/copilot-instructions.md`, custom lead/review scripts, handoff files, home-made subagent
  definitions in `.claude/agents/`, notes in another repo that only describe this one. List each with what you will
  keep (move its repo-specific facts: test commands, risky areas, machines, release, rules) and what you will delete.
- **User config**: `~/.config/baton/config.toml` (Windows: `%USERPROFILE%\.config\baton\config.toml`). Missing →
  you will create it: `providers` = the agent CLIs found on PATH (`claude`, `codex`, `gemini`) in that order,
  `language` = the language the user writes in. It is user-level, never in the repo.

```toml
# ~/.config/baton/config.toml: which AI plans you have now (first = preferred writer) and the reply language.
providers = ["claude", "codex"]
language = "English"
```

## 2. Ask at most two questions

Ask only what code cannot tell you, in one message:

1. **High-risk areas.** Propose a list from the code (money, auth, user data and migrations, secrets, paid APIs,
   dependencies, packaging and release, CI itself) as paths or globs; the user ticks or edits. High risk means: a
   review by a different provider and the user's approval before merge. Everything else merges on green checks and
   evidence.
2. **Where checks run** (only if the repo has no CI): the platform's hosted runners (warn that private repos spend a
   monthly quota), a self-hosted runner, or only on this machine (lefthook). Skip this question when CI exists.

## 3. One preview: Accept / Edit

Show one compact block, then wait for "accept" or edits. Everything decided without asking appears here and can be
changed:

```
Baton for <repo>
  Mode           committed | local-only (files in .git/info/exclude)   ← why
  Platform       github <owner/repo> issues | gitlab | local (git-bug)
  Evidence       <type>: <how, from references/evidence/...>
  Checks         <commands>  (pre-push via lefthook; CI: <where>)
  Architecture   <tool + first rule> | none for this language
  High risk      <globs>  → cross-provider review + your approval
  Approval       only high risk; others merge on green + evidence
  Files          AGENTS.md (+ CLAUDE.md), lefthook.yml|lefthook-local.yml[, CI, PR template]
  Old to remove  <file>: facts moved to AGENTS.md <section>; ...
  User config    ~/.config/baton/config.toml: providers=[...], language=...
```

**Mode rule.** Default is **local-only**: AGENTS.md, CLAUDE.md and the lefthook file go into `.git/info/exclude`
(shared by every worktree of the clone), and hooks go in `lefthook-local.yml` when the repo already tracks a
`lefthook.yml`. Propose **committed** only when the repo is the user's own and has (or wants) CI: CI files only work
when committed, so ask that as a separate yes/no inside the preview. Never change a company pipeline.

## 4. Write, try, report

Templates are in this skill's `templates/` folder. Fill them; do not invent extra files.

1. **AGENTS.md** from `templates/AGENTS.md`: the baton block between the markers (managed by baton) and the repo
   sections below it (owned by the user). An existing AGENTS.md: insert the block at the top and merge the sections;
   never drop the user's rules. Keep it under about 60 lines: anything a check can enforce belongs in a check.
2. **CLAUDE.md** containing `@AGENTS.md` if Claude is a provider and the file is missing; an existing CLAUDE.md gets
   that line added. Gemini: see `references/provider/gemini.md`.
3. **lefthook** from `templates/lefthook.yml`: block pushes to the integration branch, run the fast checks on
   pre-push. Install with `lefthook install` (offer `npm i -D lefthook`, `brew install lefthook`, `scoop install
   lefthook`, `go install` or the release binary if missing). If `lefthook install` creates an empty `lefthook.yml`
   in local-only mode, exclude it too.
4. **CI and PR template** only in committed mode and only if the user said yes: `templates/ci-github.yml` or
   `templates/ci-gitlab.yml`, adjusted to the detected commands and runner; `templates/pull_request_template.md`.
5. **Labels** on the platform: `risk:high`, `in-progress`, `needs-owner` (create if missing; skip in local mode).
6. **Old files**: delete only what the user accepted in the preview, after their facts are in AGENTS.md. Files in
   another repo: open a PR there (or list them for the user if you cannot).
7. **Try it**: run the check commands once; run `git push --dry-run origin <integration branch>` from a throwaway
   branch name only if safe; otherwise `lefthook run pre-push`. Report what passed.
8. **Commit** (committed mode): a branch `chore/baton-init`, one commit `chore: set up baton`, a PR with the preview as
   its body. Never push the integration branch.

Report in at most 8 lines: mode, files written, files removed, checks result, PR link (if any), and what the user
must still do (install a tool, enable CI, approve the PR).

## Paths

Shared references live in the `work` skill folder: `../work/references/...` from this file. Read only the files that
match what you detected.

## Hard cases (handle, do not stop)

- No git: offer `git init` + first commit; platform = local.
- Repo is not code (docs, designs): evidence = manual; checks = a link or spell check if one exists, else none.
- Company repo, cannot add files or touch pipelines: local-only, no CI files, no labels if the user has no rights.
- Only one AI provider: cross-provider review becomes a fresh session with a different model of the same provider.
- Windows, macOS, Linux, WSL: baton ships no shell scripts; lefthook runs the same config everywhere. Use the user's
  shell for commands you run.
- App needs a login: evidence uses a test account and test data; never real user data. Ask for test credentials
  location if none is documented; do not write secrets into files.
- Other people work in this repo: do not force baton on them; local-only unless the owner wants it committed.
