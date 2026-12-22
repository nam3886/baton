---
name: init
description: Set up baton in a repo for the first time. Detects platform, app type, tests, CI and any old workflow files, asks at most two questions, shows one preview to accept or edit, then writes AGENTS.md, CLAUDE.md, lefthook config and (if wanted) CI and PR template. Use when the user says "set up baton", "init baton", or runs /baton:init.
---

# baton:init

Goal: after this, the user can say "do X" in this repo and `baton:work` takes it to a merged PR. Keep it short: detect,
ask at most two questions, show one preview, write, try, report.

Run on a repo that already has a baton block → offer `baton:update` instead, **unless the platform the remote points to
now (step 1) differs from the block's `Platform` or `Issues`**: then run init again (Moving platforms, below). A
half-finished earlier run is fine to re-run: check each file before writing.

Until the preview is accepted, reply in the language the user is typing. Settings are per project, in the AGENTS.md
baton block; baton never writes to the user's own config (`~/.config`, `~/.claude`, `~/.codex`, git config).

**Never** bypass hooks or signing (`--no-verify`, `--no-gpg-sign`, `-c core.hooksPath=/dev/null`): if a hook fails, fix
the cause or tell the user. **Never** switch the branch of the user's checkout or touch its working tree (step 4).

## 0. Runner and providers (first; its own Bash call, nothing else in it)

Before any other detection, run exactly this, alone (not batched with other commands, so another command's exit
code cannot hide its result):

```
orca agent installed --worktree current --json
```

Read only this command's own result:

- Exit 0 and JSON `result.agents[]` → **runner Orca**, and these are the providers. Each `id` that
  `../work/references/runner/orca.md` maps to a provider (a CLI's id may differ from its name) is found "via Orca"; do
  **not** also run `command -v`: a host app keeps its agents off PATH, so PATH says nothing about them. Cross-review
  with them runs as an Orca worker.
- Command not found, non-zero exit or no JSON → **runner terminal**. Run `command -v <cli>` (PowerShell:
  `Get-Command`) for each CLI below, one per call; found = "PATH". A missing `gemini` says nothing about `agy`.

| CLI | Provider entry | Notes in |
|---|---|---|
| `claude` | claude | `provider/claude.md` |
| `codex` | codex | `provider/codex.md` |
| `gemini` | gemini | `provider/gemini.md` |
| `agy` | agy (Antigravity) | `provider/gemini.md` |

First provider = preferred writer, the rest = fallback and reviewer. Do not probe other install paths. The preview
shows each provider with its source, and its Providers line always ends with `add or remove any` (translated with the
rest of the preview), also when you write a note after `←`.

## 1. Detect (no questions)

Read, do not guess. Note each finding for the preview.

- **Git**: is this a git repo? No → offer `git init` in the preview. Submodules (`.gitmodules`): baton works per repo;
  note them. Monorepo (several packages, workspaces): one AGENTS.md at the root; per-package commands, and the
  checks run for the packages a change touches (and their dependents); CI and evidence per package where they differ.
- **Integration branch**: `git symbolic-ref refs/remotes/origin/HEAD` or the platform's default branch; unsure → a
  proposal in the preview. Fork: PRs target `upstream`, issues follow its settings.
- **Commit convention**: from the repo, never assumed. Precedence: commit-message config (commitlint, commitizen) > release/changelog config (release-please, semantic-release,
  git-cliff) > history > a doc's prose; a PR-title check sets the PR title rule only. Config first: commitlint (`commitlint.config.*`, `.commitlintrc*`,
  a `commitlint` key in `package.json`), release-please (`release-please-config.json`), semantic-release (`.releaserc*`),
  commitizen (`.czrc`, `cz.toml`), git-cliff (`cliff.toml`), a PR-title check in CI (`action-semantic-pull-request`),
  and any commit rule in CONTRIBUTING or the old AGENTS.md/CLAUDE.md. Then history: `git log -n 50 --no-merges
  --format=%s`; if most subjects share one form (`type(scope): subject`, `[TICKET-1] ...`), that is the convention.
  Mixed history → the config or documented rule if there is one; no source gives a rule → `free form`, never invented. Record it as one line, always with a PR title part (also when commits are free form): the format,
  allowed types and scopes if configured (a linter's scope list is closed: every commit baton writes uses one of them
  or none), language of the subject, and the PR title format: `same` unless a title check or the
  merge method gives it its own (then name it, e.g. `PR title: Conventional Commits` over ticket-prefixed commits). A rule found in an old file you will delete is moved here, not lost.
- **Platform**: `git remote -v`. For an SSH remote the host is what SSH connects to, not the text in the URL:
  `ssh -G <host in the URL>` → its `hostname` line (an alias may name another service; `ssh.github.com` and
  `altssh.gitlab.com` mean the main host). github.com (or a host `gh auth status` lists, such as Enterprise) → `references/platform/github.md` (from the `work` skill folder, see paths
  below); gitlab.com (or a host `glab auth status --all` lists) → `gitlab.md`; anything else or no remote → `local.md` (git-bug). Check the CLI is installed and
  logged in (`gh auth status`, `glab auth status`); missing → local mode for issues, say so. Several `gh` accounts:
  pick the account first (as `github.md` says), then run `gh repo view`; never `gh auth switch`.
  GitLab: `glab api user` names the account at work. Several accounts on that host → `gitlab.md` (a `GLAB_CONFIG_DIR`
  per account): the local setting is a preview line, the login is the user's to run.
- **GitLab project settings**: `glab api projects/<id>` → `only_allow_merge_if_pipeline_succeeds`, `squash_option`,
  `merge_method`, `merge_commit_template`, `squash_commit_template`. Propose on the `Project settings` line, only what
  differs: "Pipelines must succeed" on (only when a pipeline runs on MRs, already or through this init; otherwise
  nothing could merge); `merge_method` `rebase_merge` (semi-linear: an MR is tested on the latest integration branch
  before it merges; `ff` already does this, leave it); `squash_option` as history and the commit rule show (squashed
  MRs → `default_on`, kept commits → `default_off`), never `always`: batched MRs must keep their own commits
  (`gitlab.md`, Batch); commit templates that give the `Commits` format (e.g. `%{title}` first, then `%{issues}` only
  when issues close on merge; `free form` → leave them). Org-managed (below) or no Maintainer role: report only.
- **Where issues live**: `gh repo view --json hasIssuesEnabled`. Disabled, or the docs / `.github/ISSUE_TEMPLATE/config.yml`
  / old AGENTS.md point to another repo, or a hub repo of the owner has a label naming this repo (e.g.
  `repo:<this repo>`) → issues are kept in that hub (note `owner/hub` and the label as the hub spells it; a hub without
  one needs no label). Issues off and no hub found → ask in question 2, do not turn
  Issues on. A same-named label in a repo is a hint, not proof it is the hub: show it in the preview.
- **Canonical names**: every repo init records or writes (this one, hub, upstream, other repos; in any file, PR body
  or command) goes by its current full name, not as the remote URL, old docs or a label spell it: a renamed or
  transferred repo redirects, so the stale name seems to work. Ask the platform for each: `gh api repos/<o>/<r> -q
  .full_name` (Enterprise: `--hostname`); GitLab: `glab api projects/<url-encoded path>` → `path_with_namespace`.
  Different → record the new name, show `old → new` in the preview only and suggest `git remote set-url` (the user runs
  it). Lookup fails → keep it, marked `(unverified)`. The old name goes into no file or PR body, not even as "formerly ...". Local or unknown host: as is. A hub label may still carry the
  old name: use the label that exists.
- **Who manages the platform settings**: the repo belongs to an organization or group, or others administer it → ask
  once (question 2) whether baton may change them; the user's own personal repo → yes. **Org-managed** = change no
  project setting (merge method, squash, pipelines-must-succeed, branch rules, templates, including a PR/MR template
  file); create labels only if the user says they may. Record it on `Platform settings`; it is not asked again.
- **Write access**: can the user push branches here? (`gh repo view --json viewerPermission`.) A fork without write
  access → PRs go from the fork. Note it.
- **Ownership**: the user's own repo, or a company/shared repo? Signals: owner is an org the user does not own,
  CODEOWNERS, protected pipelines, other active committers (`git shortlog -sn --since=90.days`). Shared or company →
  default **local-only** (nothing committed, nothing in the pipeline changed).
- **Direct pushes to the integration branch**: the push block of step 4 refuses them, so a release or deploy that
  relies on one stops working. Search the tracked files that run or prescribe a push: scripts in any language, task
  runners, package scripts, release-tool configs, CI jobs, docs. Counts: any push whose destination includes the
  integration branch, as the hook judges it: named (`git push <remote> <branch>`, `HEAD:<branch>`, also alongside
  tags); `--all` or `--mirror` from any branch; a push with no refspec (bare, `--follow-tags`) that the repo's push
  config or the branch it runs on sends there; an API or library call, or a release tool's setting or default, that
  commits and pushes to it. Does not count: pushing only tags (`git push <remote> <tag>`, `--tags`) or only other
  branches. Read what each line does, do not match text alone.
  Note `file:line`, the command and where it runs (a `git push` on a person's machine: the
  hook refuses it; CI, where the hook usually is not installed, or an API call, which runs no hook: it still breaks the
  rule and any branch protection).
  **Fix to propose**, as exact before → after lines: the version bump (changelog, generated files) lands through a PR
  like any change; after it merges, the script fetches and pushes **only the tag**, created on the merged commit of the
  integration branch. A release tool with its own PR mode: use that. A push that is not a release: push a branch, open
  a PR. The same branch name pushed to another remote (a deploy) is refused too: show it, the owner picks how it
  deploys instead (from CI or a tag). **Never** propose a hook exception: no skip variable, no remote or branch
  carve-out, no bypass. Company or shared pipeline: report it, do not change it.
- **App type → evidence**: read the code, then pick one file from `references/evidence/`: web (also browser
  extensions, Electron) · desktop · mobile · game · logs (CLI, API, library) · manual (hardware, non-code repos).
- **Install**: the command that makes a fresh clone able to run the hooks and checks (from the lockfile and the tool
  files; the clean, lockfile-respecting form; more than one → all, in order). Record it on the `Install` line: `work`
  runs it in every new worktree. Nothing to install → `none`.
- **Heavy suite**: a full end-to-end, soak or load suite, or tests that alone push the PR pipeline past the repo's target (default about 10
  minutes; read recent run durations). It runs after merge on the integration branch for the newest tip only (GitHub:
  its own workflow with `concurrency` `cancel-in-progress`; GitLab: only that job `interruptible`, `resource_group`),
  not in the PR gate (DORA continuous integration; Google SWE book,
  postsubmit). Cannot tell → ask (question 2). Move nothing in an existing pipeline without its own yes.
- **Flaky tests**: note how the test tool retries and skips. Propose retries on CI only, a logged and uploaded record
  of pass-on-retry, and a checked-in quarantine list where each entry links an issue (`../work/SKILL.md`, Tests).
- **Tests and checks**: the commands that exist (package scripts, Makefile, pyproject, go test, cargo test...),
  linters, type checkers, an architecture-rule tool for the language (import-linter, dependency-cruiser,
  ArchUnit, go-arch-lint...). No tests at all → plan one smoke test and say "tighten later". Split them: **fast**
  (lint, types, quick or changed-files tests; about 2 minutes at most, this is what runs on the machine) and
  **full** (the whole suite, slow or needing services; this is for CI). A repo with no CI runs the full suite on the
  machine too, before a PR is marked ready, not on every push.
  **The pre-push command is never the repo's default test command** (`pytest`, `npm test`, `go test ./...`,
  `cargo test`): that is the full suite. Pick quick tests only from a convention the repo's tooling already has: a
  marker (`pytest -m "not slow"`), related-test selection (`jest --findRelatedTests`, `vitest related`), `go test
  -short`. No such convention → pre-push is lint and type check only; do not invent a test split. Anything slow or
  of unknown duration is full, whether or not CI exists.
- **CI**: `.github/workflows`, `.gitlab-ci.yml`, other. Note where it runs (hosted, self-hosted labels) and whether it
  runs on PRs/MRs. Only on branch pushes → `Merge` is `owner approves each merge` (no auto-merge; `work` step 9);
  propose a PR/MR trigger on the user's own repo only. A public repo
  must not use self-hosted runners for pull requests from forks; say so if you see it. **Cost**: do not just "keep
  CI". Read `runs-on` of each job, the `on:` triggers, and whether the repo is private (`gh repo view --json
  isPrivate`; GitLab: project visibility). **Private repo → always call the runners API** (`platform/<name>.md` has
  the command), even when no job names a self-hosted label; never write "runner not checked". Then the preview: (a)
  names each costly job, costliest first (macOS, then Windows, then Linux) and the trigger that runs it; (b) flags
  double runs: `push` on all branches (no `branches:` filter) plus `pull_request` runs every commit of a PR branch
  twice, and a macOS/Windows job on every push to the integration branch; propose one trigger or a branch filter;
  (c) matches each costly job to the online runners from the API one by one: a job moves only if the runner's OS and
  labels satisfy that job's `runs-on` (a hosted label such as `ubuntu-latest` needs only a matching OS; a Windows or
  macOS job never moves to a Linux runner; matrix OS entries, and jobs with an `if:` condition, are judged
  separately), and says which jobs stay hosted. An online runner whose OS or labels the API or the facts do not report
  is proposed for the jobs it could take, marked `(unverified: OS)`. A runner that does not match, none online, or no
  access to the list → say which and propose no runner for that job. Public repo → hosted is free, never propose self-hosted.
  Proposals only; init changes no workflow without the user's accept.
  **GitLab runners**: never assume shared runners. Read the online runners and their tags (`gitlab.md`): jobs get the
  tags of a runner that fits (`tags:`); several fit, or none can be read → propose `(unverified)`. An existing
  `.gitlab-ci.yml` is compared with `templates/ci-gitlab.yml` (MR and integration-branch rules, auto-cancel, tags,
  pinned images, timeouts, artifact expiry, cache, per-job compose project and clean up) on the `CI hygiene` line.
  **Existing GitHub workflows, hygiene**: compare with `templates/ci-github.yml` and note what is missing: (a) no
  `permissions:` block → `contents: read` at the top, plus a job-level block for each job that needs more (read what its
  steps do; unsure → propose nothing for that workflow and say why); (b) dependencies installed without a cache → the
  setup action's built-in cache, as the template lists (not on a persistent self-hosted runner); (c) on a self-hosted
  runner only: a `runs-on` naming one machine → a capability label several runners can share (put it on the runner
  first; this change goes on this line, not on `CI cost`), a database service that leaves an anonymous volume (no tmpfs or mount on the image's `VOLUME` path), or a cache
  copied per runner on one host → the template's fix. Show them on the
  `CI hygiene` line. Company or shared pipeline: report only.
- **Old workflow files**: agent or process docs and scripts that baton replaces: old AGENTS.md/CLAUDE.md sections,
  `.cursorrules`, `.github/copilot-instructions.md`, custom lead/review scripts, handoff files, home-made subagent
  definitions in `.claude/agents/`, notes in another repo that only describe this one. List each with what you will
  keep (move its repo-specific facts: test commands, risky areas, machines, release, commit convention, rules) and what you will delete.
  Notes in **another repo** get their own preview line, not `Old to remove`: they are left alone unless the user asks
  for that cleanup in so many words.
- **Kept rules need an enforcer**: a rule carried over can depend on something the old setup did (close, tag, label,
  bump, block, check, notify, deploy). Read what every script, job and hook you will delete actually does, not only
  what its docs say. Then, for each kept rule that needs something to happen or be checked, name what still does it
  afterwards: a remaining script, CI job, hook, platform or tool config, or a `baton:work` step (read
  `../work/SKILL.md`). A script or job counts only if something still runs it. A step that exists only
  in the files being deleted is not one; neither is a person or an agent
  "remembering", unless the rule already gives that step to them. Rules an agent obeys just by reading them (style,
  "never edit vendored code") need none. Nothing does it → `kept rule has no enforcer` in the preview, with what did
  it before and a proposal: the standard way of the platform or of baton, which changes the rule (e.g. "issues close
  at release, never `Closes`" whose closing script goes → close on merge: `Closes #N`, or
  `baton:work` closes it where no keyword does, as with git-bug), or the
  missing step added to a named script or CI job, which keeps it. The user decides.
- **Contradictions**: read the repo's own agent instructions (AGENTS.md outside the baton markers, and what it or
  CLAUDE.md includes) against the block init will write and `../work/SKILL.md`. Two rules that cannot both be followed
  make an agent pick one at random (Claude Code memory docs), for example a manual full gate before merge or deploy that
  repeats what CI ran on the PR/MR, or a deploy that needs the owner's approval each time while CI deploys automatically, against
  `baton:work` Deploy. Each is a preview line quoting the repo's rule and the kit's. The owner
  decides; without their own yes the repo's text stays, and baton never rewrites it on its own.
- **Open baton PRs**: for this repo and each other repo a PR could go to, follow `../work/references/baton-prs.md`;
  an earlier run may already have opened the one you are about to plan.
- **Language and providers** (per project, stored in the AGENTS.md block): `Language` = the template's line with the language the user is
  typing, suggested in the preview (no separate question); they keep it, edit it or trim its scope. `Providers` = the list from step 0.
- **Existing hooks**: `git config --get core.hooksPath`; the files in `git rev-parse --git-path hooks` (not
  `*.sample`), what each does; hook-manager configs (lefthook, Husky, pre-commit) and the hook names they define.
- **Kit files already there**: for each file init would write (AGENTS.md, CLAUDE.md, GEMINI.md, lefthook), is it
  tracked (`git ls-files`), dirty (`git status --porcelain`), or absent? `.git/info/exclude` hides only untracked files.
  Record `created` or `edited` per file.
- **Environment**: runner Orca (step 0) worktrees are made through Orca; otherwise git.
  Note the user's current branch and whether the tree is dirty: init leaves both as they are.

## 2. Ask at most two questions

Ask only what code cannot tell you, in one message. Anything else unsure goes to the preview as a proposal marked
`(unverified)`, never a third question:

1. **High-risk areas.** Propose a list from the code (money, auth, user data and migrations, secrets, paid APIs,
   dependencies, packaging and release, CI itself) as paths or globs; the user ticks or edits. High risk means: a
   review by a different provider and the user's approval before merge. Everything else is ready on green checks and
   evidence; the `Merge` line says who merges.
2. Only what is still open, if anything: **where checks run** (only if the repo has no CI): the platform's hosted
   runners (warn that private repos spend a monthly quota), a self-hosted runner, or only this machine (lefthook);
   and, only when Issues are off and no hub was found, which repo holds the issues and its label; for an organization's
   repo, whether baton may change platform settings and create labels; and, if detection could not tell, whether there
   is a heavy suite. All in this one question, asked even when question 1 is also asked; skip each that does not
   apply.

## 3. One preview: Accept / Edit

Show one compact block, then wait for "accept" or edits. Everything decided without asking appears here and can be
changed:

```
Baton for <repo>
  Mode           committed | local-only (files in .git/info/exclude)   ← why
  Platform       <host> · github <owner/repo> issues | github, issues in <owner/hub> label repo:<name> | gitlab | local (git-bug)
  Integration    <branch>, push remote <name>; side effects: <labels in repo X, issues in repo Y>
  Owner          <login whose official PR review approves high-risk changes; default the repo owner, an org needs a person>
  Merge          auto on green (+ approval if high risk) | you merge | owner approves each merge (CI not on PRs)   ← default: auto on your own repo, you merge on a shared one
  Install        <command run in every new worktree> | none
  Test tiers     PR gate: <fast jobs> · target <minutes> · after merge: <heavy suite, newest tip only> | none · quarantine list: <path | none yet>
  Settings       yours to change | org-managed: left as they are; labels yes | no
  Account        gh account <owner or the one with access> (token per command, active account untouched) | glab account <username> (+ GLAB_CONFIG_DIR if several)
  Language       <language> for replies, issues, PR bodies, comments and reports; code and code comments in English  ← what you are typing; change or trim it here
  Providers      <each provider found, by its own name, with source: (PATH) or (via Orca)>; add or remove any
  Commits        <format, types, subject language; PR title: same | its own format | free form> ← from <config file | git log | CONTRIBUTING | none detected>
  Evidence       <type>: <how, from references/evidence/...>
  Checks         pre-push (fast): <commands> · full: <commands> in CI <where> | on this machine (no CI)
  CI cost        <private repo: costly jobs (macOS/Windows) + double-run triggers → quota warning; runners API result; proposal: self-hosted <label>, online | none online>
  CI hygiene     <workflow file: missing permissions block | dependency cache | runner name, service volume, per-runner cache → exact change; a yes of its own>
  Architecture   <tool + first rule> | none for this language
  High risk      <globs>  → cross-provider review + your approval
  Approval       only high risk; others are ready on green + evidence (`Merge` says who merges)
  Files          AGENTS.md (+ CLAUDE.md, + GEMINI.md), lefthook.yml|lefthook-local.yml[, CI, PR template], each created|edited
                 (a tracked or dirty file cannot be hidden: committed mode, or leave that file out)
  Hooks          <each existing hook or hook setting>: kept as is | <exact change> ← <why> ; new: <hooks baton adds>
  Worktrees      local-only: .git/hooks/post-checkout copies the kit files into every new worktree | not automatic: <why>
  Project settings  GitLab only: <setting: old → new>, one per line
  Other changes  <tool installed, labels created, any config or setting written: what ← why> | none
  Direct pushes  <file:line `command`> → refused by the push block; proposed: <before → after> | none found
  Old to remove  <file>: facts moved to AGENTS.md <section>; ...
  No enforcer    kept rule has no enforcer: "<rule>" (was <file:line>) → proposed: <standard way | step to add, where>
  Contradictions <file:line "rule"> vs <kit rule> → yours stays (default) | <exact new text>: a yes of its own
  Other repos    <owner/name>: <files> → leave it (default) | open a cleanup PR: say "clean <owner/name>"
  Open PRs       <URL of an open baton PR for the same purpose> → reused, no new one
  Your checkout  stays on <branch>, untouched; committed files go through a separate worktree
```

Leave out `Test tiers` when the repo has and gets no CI (the block line says `none (no CI)`), and `Project settings`, `CI hygiene`, `No enforcer`, `Contradictions`, `Other repos` and `Open PRs` when there is nothing to show. A plain "accept" never touches
another repo. `No enforcer`: one line per rule; accept takes the proposal, "keep <rule>" keeps it, written in AGENTS.md
as done by hand and by whom. A change to a tracked file follows the same asking rule as `Direct pushes` below.
`CI hygiene`: a plain accept does not change an existing workflow; it needs its own yes and goes in a PR from a worktree.
`Direct pushes`: accept covers the proposed change in committed mode (it goes in the init PR); in local-only mode the
file is tracked, so ask for it separately (its own PR from a worktree). Declined → change nothing there, install the
push block all the same, and say in the report and in AGENTS.md `Release` that `<file>` will be refused until changed.

**The accepted preview is the whole change list.** Anything written, installed, created or run that alters the repo,
its git directory, a setting or the platform is on it. Changing, replacing, renaming, disabling or removing an existing
hook, config or setting is its own line with the reason; no line → do not do it. Something found necessary after the
accept → show the changed preview and wait again, or leave it and report it as a suggestion. Nothing is ever reported
as done "outside the preview".

**After an edit, redo what it invalidates before writing.** Show the preview again with the recomputed lines; do not
write from the first computation. In particular, an edit that changes the CI jobs, their OS or runner, the triggers
or the visibility (such as "move everything to ubuntu-latest") re-runs the CI cost matching of step 1 (a)-(c) on the
edited jobs against the online runners from the API (call it again if you did not hold the result); a hosted label such
as `ubuntu-latest` is matched by OS, so on a private repo an online self-hosted Linux runner is proposed for it (public
repo: never). Then wait for a fresh accept of the recomputed preview; an accept given before the edit does not cover
it. An edit to `Commits`
changes nothing else; an edit to Providers, Mode or Files updates the lines that cite them.

**Mode rule.** Default is **local-only**: AGENTS.md, CLAUDE.md, GEMINI.md and the lefthook file go into `.git/info/exclude`
(shared by every worktree of the clone), and hooks go in `lefthook-local.yml` only when the repo already tracks a
`lefthook.yml`. Propose **committed** for CI files only when the repo is the user's own and has (or wants) CI: CI files only work
when committed, so ask that as a separate yes/no inside the preview. Never change a company pipeline. Exception that
overrides the default: a kit file that is already tracked cannot be hidden by `.git/info/exclude`. Say so in the
preview and offer exactly two ways: committed mode (a PR from a worktree; the owner decides) or no baton block in
that file. Never offer to edit a tracked file in place in local-only mode, dirty or not.

## 4. Write, try, report

Templates are in this skill's `templates/` folder. Fill them; do not invent extra files.

**Where to write.** Local-only: the files are untracked and excluded, so write them in the user's checkout; do not
change its branch. Committed: make a worktree for branch `chore/baton-init` from `<base ref>` (`<target-remote>/<integration branch>`: `upstream` for a fork, else `origin`; the local branch when there is no remote) as
`../work/references/runner/<orca|terminal>.md` says (Orca when step 0 found the Orca runner, else git), write and
commit there, and leave the user's checkout on its branch, dirty files and all. Never `git checkout`/`switch`/`stash`
in the user's checkout.

1. **AGENTS.md** from `templates/AGENTS.md`: the baton block between the markers (managed by baton) and the repo
   sections below it (owned by the user). An existing AGENTS.md: insert the block at the top and merge the sections;
   never drop the user's rules (one with no enforcer is
   changed or marked only as the user decided in the preview). `Issue closing` = on merge, unless a kept or added
   mechanism closes them: then name it and when. Keep it under about 60 lines: anything a check can enforce belongs in a check.
2. **CLAUDE.md** containing `@AGENTS.md` if Claude is a provider and the file is missing; an existing CLAUDE.md gets
   that line added. **GEMINI.md** when gemini or agy is a provider: the line `@AGENTS.md` plus the line "for tasks that change this repo, read the installed baton plugin's `skills/work/SKILL.md`"; record both as created or added in Kit files. Both follow the tracked-file rule above: in local-only mode a tracked
   CLAUDE.md or GEMINI.md is not edited.
3. **lefthook** from `templates/lefthook.yml`: block pushes to the integration branch, run only the fast checks on
   pre-push: `baton-checks` runs every command on the AGENTS.md `Fast` line, the type check included when the repo has
   one (a check only written down gets skipped) (the full suite goes to CI; with no CI it is run before a PR is ready, see `work`). Install with `lefthook install pre-push` (only that hook: a bare `lefthook install` renames any
   existing hook whose name a lefthook config defines; never `--force` or `--reset-hooks-path`, which disable hooks) (offer `npm i -D lefthook`, `brew install lefthook`, `scoop install
   lefthook`, `go install` or the release binary if missing). An existing hook system stays and is extended through its own config:
   lefthook already installed → add the `baton-*` commands to its config (or `lefthook-local.yml`); another manager
   (`core.hooksPath` such as Husky, pre-commit) → say so in the preview and add the baton commands through that
   manager in committed mode only, wrapped in `# baton:start`..`# baton:end` comment lines (a `baton-` command name where the manager names tasks) so update and remove find them (a tracked hook file is not edited in local-only mode); a plain `.git/hooks/pre-push`
   → leave it and tell the user, no hook is installed. Never insert text into a hook script that may `exit` or read stdin. If `lefthook install` creates an empty `lefthook.yml`
   in local-only mode, exclude it too.
   **Local-only, worktrees**: a new worktree has none of the excluded files, so agents there see no rules and lefthook,
   with no config, lets every push through. Write `templates/post-checkout`, its list filled with the excluded kit
   files, to `.git/hooks/post-checkout` and make it executable (`chmod +x`): git runs it on `git worktree add`, whoever
   calls it. A shell-script `post-checkout` already there: insert the `# baton:start`..`# baton:end` block right after
   its first line (a preview line). `core.hooksPath` set, or that slot is a hook manager's or not a shell script →
   change nothing, preview says `not automatic` (`baton:work` still copies for its own worktrees). Record it in Kit files.
4. **CI and PR template** only in committed mode and only if the user said yes: `templates/ci-github.yml` or
   `templates/ci-gitlab.yml` (org-managed: no PR/MR template, whatever the yes covered), adjusted to the detected commands and runner (keep `permissions:`; `container:`/`services:` only on hosted Ubuntu or a
   self-hosted Linux runner with Docker, `runs-on` still by label); `templates/pull_request_template.md`.
5. **Labels** on the platform: `risk:high`, `in-progress`, `needs-owner` (create if missing; skip in local mode or when
   org-managed without a yes for labels;
   GitLab: `glab label create -n <name> -c "#<hex>"`). **GitLab project settings** accepted in the preview:
   `glab api -X PUT projects/<id> -F only_allow_merge_if_pipeline_succeeds=true -f squash_option=<value>
   -f merge_method=<value> -f squash_commit_template="<template>" -f merge_commit_template="<template>"` (only the accepted fields), then read
   them back.
6. **Old files**: delete only what the user accepted in the preview, after their facts are in AGENTS.md. Files in
   another repo: only if the user asked for that cleanup; then `../work/references/baton-prs.md` first, and open a PR
   there only if none exists (cannot → list the files for the user). Apply an accepted direct-push fix and write the
   new release steps in AGENTS.md `Release`.
7. **Try it**: in local-only mode with the worktree hook, `git worktree add --detach <temp path>`, check the kit
   files are there, `git worktree remove <temp path>`. Then run the fast check commands once and time them (over about 2 minutes → trim them). Test the push
   block with `git push --dry-run origin HEAD:refs/heads/<integration branch>` (the hook must refuse it); if that is
   not safe here, say it was not tested. Lefthook skips every pre-push command in a repo with no tracked files: say so,
   and prefer a platform branch protection for the integration branch where the plan allows it. `lefthook run pre-push` runs only the checks, not the push block. Report what passed.
8. **Commit** (committed mode): in that worktree, one commit `set up baton` in the `Commits` format (default `chore: set up baton`; only an allowed scope or none; hooks run, no `--no-verify`), push
   `chore/baton-init`, a PR with the preview as its body (`../work/references/baton-prs.md`: reuse an open one). Check the staged diff first: only baton's files and the changes accepted in the preview. Never push the integration branch. Then remove the worktree
   (the branch lives on the PR).

Before reporting, compare the hooks folder, `git config --local --list` and `git status --porcelain --ignored` with
what you saw before writing: a difference the preview does not list is undone.

Report in at most 8 lines: mode, files written, files removed, checks result, PR link (if any), and what the user
must still do (install a tool, enable CI, approve the PR).

## Moving platforms

The block names one platform and the remote now points to another: detect again as above, keep the repo's own choices
(checks, risk, language, providers, merge), and show the preview with `old → new`. Add to it:

- **Stale refs**: `origin/*` left from the old host make branches that were never pushed to the new one look present.
  Compare `git ls-remote --heads <remote>` with `git branch -r`; keep a local branch for each commit only an old ref
  holds, then `git fetch --prune <remote>` and `git remote set-head <remote> -a`, before any worktree is made. Until
  then take the integration branch from `git ls-remote --symref <remote> HEAD`: `origin/HEAD` is still the old host's.
- **Open work**: a branch cut before the CI file reached the new integration branch gets no pipeline and cannot merge
  under "Pipelines must succeed": after the CI file has merged, rebase it on the new integration branch. A branch already
  on the new host: its remote tip must be in the local branch before the rebase (else stop: someone else's commits), and
  push with `--force-with-lease=<branch>:<that tip>`. List the branches; rebase only the user's own, on accept.
- **Old platform**: issue and PR numbers do not carry over; old CI files and templates go on `Old to remove`.

## Paths

Shared references live in the `work` skill folder: `../work/references/...` from this file. Read only the files that
match what you detected.

## Hard cases (handle, do not stop)

- No git: offer `git init` + first commit; platform = local.
- Repo is not code (docs, designs): evidence = manual; checks = a link or spell check if one exists, else none.
- Company repo, cannot add files or touch pipelines: local-only, no CI files, no labels if the user has no rights.
- Only one AI provider: cross-provider review becomes a fresh session with a different model of the same provider.
- Windows, macOS, Linux, WSL: baton ships no script files; the one-line push block needs `sh` (Git for Windows has it), and the same lefthook config runs everywhere. Use the user's
  shell for commands you run.
- App needs a login: evidence uses a test account and test data; never real user data. Ask for test credentials
  location if none is documented; do not write secrets into files.
- Other people work in this repo: do not force baton on them; local-only unless the owner wants it committed.
