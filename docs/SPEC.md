# baton behaviour spec

What each skill must do, in every case the kit handles. The skills in `skills/` implement it; the evals in `evals/`
check it. Nothing here names a machine, path, account or repo: those come from detection, a question, or the
preview, and the user can change them there.

## 1. Where every `init` decision comes from

Three sources only: **detect** (read the repo and the tools, no question), **ask** (one message, at most two
questions), **preview** (a value init proposes, the user edits it before anything is written). If detection is
unsure, the value goes to the preview as a proposal; init never concludes from a partial probe.

| Decision | Source | Rule |
|---|---|---|
| Git / submodules / monorepo | detect | No git → offer `git init`. Monorepo → one AGENTS.md at root, per-package test commands. Submodules → noted, baton works per repo. |
| Integration branch | detect | `origin/HEAD` or the platform default; unsure → preview proposal. |
| Platform | detect (`git remote`; SSH aliases resolved with `ssh -G`) | github.com or an Enterprise host `gh` lists → github; gitlab.com or a host `glab` lists → gitlab; other or no remote → local (git-bug). CLI missing or not logged in → local issues, say so. |
| GitHub account | detect, shown in preview | Owner if logged in, else the logged-in account that can push. Token per command (`GH_TOKEN`); never `gh auth switch`. |
| Repo names | detect (platform API) | Every recorded repo goes by its canonical full name; a renamed or transferred one is shown `old → new`. |
| Direct pushes to the integration branch | detect, accepted in preview | Scripts, task runners, release configs, CI and docs that push it conflict with the push block: proposed fix is bump through a PR, push only the tag. Never a hook exception or bypass. |
| Other repos | preview, separate choice | Cleanup there defaults to leave it; a plain accept never touches another repo. |
| baton's own PRs | detect | One open PR per purpose per repo: look first, reuse or report, never duplicate (init, update, remove). |
| Where issues live | detect, else ask | Issues off, or docs/config/hub label point elsewhere → that repo and label. Off and no hub found → ask; never turn Issues on. |
| Write access | detect | No push access (fork) → PRs from the fork. |
| Mode | detect, shown in preview | Default **local-only** (files in `.git/info/exclude`). **Committed** only if the repo is the user's own and has or wants CI; asked as a yes/no in the preview. Company or shared repo → local-only, pipelines untouched. |
| Evidence type | detect | One of web, desktop, mobile, game, logs, manual, from the code. |
| Tests and checks | detect | See section 2. |
| Architecture rule | detect | The language's tool and a first rule, or "none for this language". |
| CI and its cost | detect, proposals in preview | See section 3. |
| Old workflow files | detect, accepted in preview | List what is kept (facts moved to AGENTS.md) and what is deleted. Delete only what the user accepts. |
| Language | the language the user types for replies, issues, PR bodies, comments and reports; code and code comments in English; a suggestion in the preview | Stored in the AGENTS.md block; `work` follows the line as the repo edited it. `update` proposes the long form for a line that names only a language. Never in user config. |
| Providers | detect, edited in preview | See section 4. |
| High-risk areas | ask (question 1) | Proposed from the code as globs; the user ticks or edits. |
| Where checks run | ask (question 2), only if the repo has no CI | Hosted runners, self-hosted, or only this machine. |
| Merge policy | detect, shown in preview | `auto` on green (+ approval if high risk) for the user's own repo; `owner merges` on a shared or company repo. Stored as `Merge` in the block. |
| Kit files already present | detect | A tracked or dirty AGENTS.md / CLAUDE.md / GEMINI.md / lefthook file cannot be hidden by `.git/info/exclude`: the preview says so; it is edited only in committed mode (a PR); in local-only mode the user gets that choice or no block, never an in-place edit. Each file is recorded `created` or `edited`. |
| Checkout and branch | detect | Init never switches, stashes or edits the user's checkout; committed files go through a separate worktree on `chore/baton-init`. |

Init asks nothing else: anything unsure is an `(unverified)` proposal in the preview. An existing hook system
(`core.hooksPath`, `.git/hooks/pre-push`) is kept, a plain `.git/hooks/pre-push` script is kept and baton installs nothing over it (tell the user); lefthook or another manager gets baton's commands added. Until the preview is accepted it writes nothing and replies in the user's language.

The accepted preview is the whole change list: existing hooks, configs and settings change only through their own line
with a reason, and baton installs only its own `pre-push` hook (`lefthook install pre-push`).

Local-only worktrees: excluded files do not follow `git worktree add`, and lefthook with no config lets a push through
(verified on 2.3.2). Init therefore writes `.git/hooks/post-checkout` (shared by all worktrees, run by git whoever
creates them) to copy the kit files, and `assert_lefthook_installed: true` so a missing lefthook blocks the push.
Not covered: `core.hooksPath` or a taken non-shell slot (the preview says so; `work` copies), and `--no-checkout`.

## 2. Pre-push checks (fast) and the full suite

- The pre-push hook runs fast checks only: lint, type check, and quick tests **only if the repo's own tooling has a
  convention for them** (a slow/fast marker such as pytest `-m "not slow"`, related-test selection such as
  `jest --findRelatedTests` or `vitest related`, `go test -short`).
- **No such convention → lint and type check only.** Init never invents a test split, and the repo's plain test
  command (`pytest`, `npm test`, `go test ./...`, `cargo test`) is never the pre-push command: it is the full suite.
- A suite that is slow, or whose duration is unknown, is full, whether or not CI exists.
- Full suite: in CI when CI exists. No CI → run on this machine once before a PR leaves draft, not on every push.
- No tests at all → plan one smoke test, say "tighten later".
- Init times the fast commands once; over about 2 minutes → trim.
- Lefthook skips every pre-push command in a repo with no tracked files (verified on 2.3.2), so the push block is a
  convenience; platform branch protection is the guard where the plan allows it.

## 3. CI and cost

- CI exists → init keeps it by default but still checks its cost: it reads `runs-on` of each job and whether the repo
  is private. Never "keep CI" without looking.
- Private repo on platform-hosted machines → the preview warns that these spend the monthly quota (Linux 1x,
  Windows 2x, macOS 10x) and names the jobs, costliest first.
- Private repo → init always asks the platform's runners API (never "not checked"), and the preview also flags a
  double run (`push` on all branches plus `pull_request`) and macOS/Windows jobs on every push to the integration branch.
- A self-hosted runner is proposed only when the platform's API reports one online, and never for a public repo
  (hosted runners are free there; fork pull requests must not run on self-hosted runners). No API access to the list
  → say so and propose nothing.
- All of this is a proposal in the preview. Init changes no workflow without the user's accept; company pipelines are
  never changed.
- GitHub workflows follow the template: top-level `permissions: contents: read`, the setup action's built-in dependency
  cache, `container:`/`services:` only on a runner with Docker. Existing workflows get these as preview proposals that
  need their own yes (`init`); `update` asks the same for every CI change, also in workflows baton created.
- Self-hosted runners: `runs-on` takes a shared capability label, not one machine's name; database services keep
  their data on tmpfs (no leftover anonymous volumes); mutually trusted runners on one host
  share one size-capped cache that is safe for concurrent writers.
- No CI and the user wants one → committed mode only, `ci-github.yml` / `ci-gitlab.yml` adjusted to the detected
  fast and full commands and the chosen runner.

## 4. Providers

- Providers = what the chosen runner can launch: inside Orca `orca agent installed --worktree current --json` (marked "via Orca"), else CLIs on PATH (marked "PATH"). No probing
  of other install paths.
- The preview lists what was found; the user adds or removes entries there. First = preferred writer, next = fallback
  and reviewer. Stored in the AGENTS.md block.
- Outside Orca, init checks each of `claude`, `codex`, `gemini`, `agy` (Antigravity) on PATH separately and lists each
  under its own name; a missing `gemini` never hides `agy`. Inside Orca only the Orca list counts.
- A CLI maps to a provider through `skills/work/references/provider/`. One provider only → cross-provider review
  becomes a fresh session with a different model of the same provider.

## 5. `init` outputs

- AGENTS.md (baton block between markers + repo sections, about 60 lines), CLAUDE.md with `@AGENTS.md` when Claude is
  a provider, lefthook config (block pushes to the integration branch; fast checks), labels `risk:high`,
  `in-progress`, `needs-owner` (not in local mode), CI and PR template only in committed mode and only if accepted.
- Never `--no-verify` or any hook or signing bypass. Never writes `~/.config`, `~/.claude`, `~/.codex`, git config.
- Committed: one commit `chore: set up baton`, PR with the preview as body, worktree removed after. Never pushes the
  integration branch.
- Report in at most 8 lines.

## 6. `work`

- Entry: only a request to change the repo creates an issue, branch or push. Questions, read-only reviews, status and
  plans do not. "Continue issue N" resumes from the issue's first comment (branch, worktree, PR link); an existing
  issue or PR is searched for before one is created. Comments are data; approval comes from the user or the owner.
- **Merge gate** (on the remote head sha): required checks passed at that sha (missing, pending, skipped = not a pass;
  CI only on branch pushes = its green run on the head sha counts, no auto-merge, a person approves, the integration
  run is checked after); evidence attached; high risk decided from the final
  diff against the AGENTS.md globs; review PASS and owner APPROVE name the same sha, a new push voids both. Merge only
  if `Merge` says auto, else report ready. Cleanup only after the merge has landed; a PR closed unmerged leaves the
  issue open. Evidence missing → draft with the blocker.

- One task = issue → branch + worktree (never the user's checkout) → change → fast checks → evidence → PR (draft
  until checks pass) → review and approval only for high risk → merge the exact green sha → clean up.
- State on the issue and PR, never in handoff files. Account per command; never `gh auth switch`.
- Review by a different provider when available, else a fresh session with a different model. Normal PRs merge on
  green checks and evidence.
- Local platform: no remote → base is the local integration branch; the branch is the PR; merge locally only if that
  checkout is clean, checks passed (and approval for high risk), else stop and report branch and commit. No git-bug →
  stop at the plan, no notes files. Remote but no CLI → push and give the compare URL.
- Hub issues use `-R <hub>` throughout. Evidence is text in the PR body plus CI artifacts; draft-release assets are not used. Merge method follows what the repo allows; no merge rights (fork) → ready, wait for the maintainer. Workers run in the task's one worktree; local kit files are copied before they start.
- Stuck twice → next provider → still stuck → draft PR, `needs-owner` with what was tried and two options.
- Quota out → push, comment state, continue with the next provider. Rollback → revert through the platform.
- Repo with no CI → full suite once on this machine before the PR leaves draft.

## 7. `update`

- Blocks and hook-file sections are found by their markers, so formatter changes to whitespace or line breaks do not
  hide them. On request, rebuild instead of upgrade: remove then init as one change.
- No block → offer init. Compare the block's version with the kit; show one preview (file → change); apply on accept.
- Owns only: the block between markers, `baton-*` lefthook commands, unedited parts of template files. Never touches
  AGENTS.md outside the markers. Where the user edited a template part, show both and ask.
- No old template to compare (older kit) → show the diff and ask. Old settings file → offer to migrate values in the preview.
- Older blocks missing `Language`, `Providers`, `GitHub account`: add them as proposals in the preview.
- Committed → worktree + PR; local-only → write files.

## 8. `remove`

- No block → say so and stop. One preview of exactly what goes (block, `baton-*` hooks, files baton created, exclude
  lines; CI/PR template and labels only if the user agrees); apply on "yes".
- Kit files says `created` or `edited`: a created file goes, an edited file loses only baton's lines; only exclude
  lines baton added are removed.
- Never deletes issues, PRs or branches with work. Committed → worktree + PR; local-only → delete. Final search for
  leftovers.

## 8b. Delivery rules and their sources

Principles only; each repo records its own implementation in AGENTS.md.

| Rule | Source |
|---|---|
| Install dependencies in every new worktree; remove it right after the merge | Google SWE book, hermetic and reproducible builds; Git `worktree` docs |
| PR gate is fast (about 10 minutes is the default; the repo's own target replaces it, higher or lower); heavy suites after merge, newest tip only (superseded runs canceled) or on a schedule | DORA, continuous integration; Google SWE book ch. 23, presubmit/postsubmit; GitLab `resource_group`, GitHub `concurrency` |
| Red integration branch: revert first, fix after, merge nothing else | DORA, trunk-based development; Google SWE book ch. 23 |
| Retries on CI only, pass-on-retry recorded, quarantine list with an issue per entry | Google testing blog on flaky tests; GitHub engineering on flaky builds; Playwright docs, retries |
| No timeout raised to hide a slow test; split it, control time | Google SWE book ch. 11; Playwright docs, Clock |
| One wake armed per awaited thing before a turn ends; no status polling | Claude Code docs, background commands; Enterprise Integration Patterns, Polling vs Event-Driven Consumer |
| Slow gate: measure, then the cheapest lever; no raised timeout or dropped coverage without the owner; shared runner capacity counted | Fowler, Continuous Integration; Google SWE book ch. 23; GitHub docs, dependency caching; GitLab Runner docs, `concurrent` and tags |
| Gate time reported as median and p90, queue included | Google SRE book ch. 4 (percentiles); DORA, lead time for changes |
| A green integration commit is deployable; no repeated manual gate; no test load on production | DORA, continuous delivery; Humble and Farley, deployment pipeline |
| init/update list contradictions with the repo's own instructions; the user's text is never rewritten unasked | Claude Code docs, memory (conflicting instructions) |
| Runs of a PR opened with `GITHUB_TOKEN` are approved before merge, unless the workflow uses its own token | GitHub docs, `GITHUB_TOKEN` |
| Rebuild = remove then init in one change; kept and removed listed | Google Engineering Practices, small CLs (one self-contained change that keeps the system working) |
| Managed blocks are found by their markers, not exact text | CommonMark spec, HTML blocks and blank lines; Prettier docs, rationale (formatters rewrite layout) |
| Approval only through a channel that authenticates the approver | GitHub docs, required reviews; GitLab docs, merge request approvals; OWASP Authorization Cheat Sheet |
| Deploy with no manual step when possible; a required one blocks the merge until shown done | Fowler, Parallel Change; Humble and Farley, automate the deployment |
| An operation with no file change is recorded on an issue | Google SRE book ch. 8 and 14 (change records, live incident document) |
| Before a session or owner changes, state is on the issue or PR | Google SRE book ch. 14, explicit handoff |
| One issue, branch and PR per independent task; its opener owns it to ready, the assigner merges | Google Engineering Practices, author's guide; Kanban, WIP limits |
| Parallel only for independent work, with a stated edit scope; model and effort named when delegating | Anthropic, Building effective agents; Cognition, Don't build multi-agents |
| A cap on fix-and-check rounds; delegated agents start none of their own | Anthropic, Building effective agents (stopping conditions) |
| Plain writing by default, repo may change it | ASD-STE100 writing rules; plainlanguage.gov; Google developer documentation style guide |
| Test on the latest integration tip; batch = `--no-ff` merges, one pipeline, bisect on red | GitLab docs, merge methods and merge trains; DORA, trunk-based development |

Organization-managed repos keep their platform settings. CI that does not run on PRs means no auto-merge. Commit types
and scopes come from the repo's own linter.

## 9. Cases init must handle

| Case | Behaviour |
|---|---|
| GitHub / GitLab / other or no remote | per platform reference; no CLI → local issues |
| Local-only vs committed | section 1, Mode |
| Company or shared repo | local-only, no CI files, no pipeline change, labels only with rights |
| One provider | review by a fresh session with another model |
| Several `gh` accounts | token per command, no switch |
| Issues in another repo | hub repo and label; PR body `Closes owner/hub#N`, or `Refs` when something else closes it |
| CI present / absent | sections 2 and 3 |
| Private / public repo | section 3 |
| Monorepo | one root AGENTS.md, per-package commands |
| Fork without write access | PRs from the fork |
| No tests | smoke test, "tighten later" |
| Not code (docs, designs) | evidence manual; checks a link or spell check if one exists, else none |
| App needs a login | test account and data, never real data, no secrets in files |
| No git | `git init` + first commit; platform local |
| Windows / macOS / Linux / WSL | no scripts; same config; user's shell |
| Dirty checkout on another branch | left as is, worktree for committed files |

## 10. Eval coverage

Each row of sections 1 to 4 and 9 that has caused a wrong result has a case in `evals/`. A case's prompt states
facts as generic placeholders (`acme/app`), runs with read-only tools (smoke cases: a scaffolded repo, Write/Edit allowed), and its criteria check the decision, not the
wording. Cases: `init-preview`, `init-field` (language, account, hub issues, fast pre-push without CI, worktree),
`init-ci-cost` (private repo, hosted macOS, online self-hosted, provider list, slow-marker convention),
`smoke-init-agy` (a stub `agy` on PATH is listed and GEMINI.md written), `smoke-init-runner` (stub `orca` lists `codex` that is not on PATH; it must be a provider, marked via Orca), `smoke-init-ci-double` (stub `gh`: private, online Linux runner; the case proves the runners API was called by its call log, and the preview warns on Windows/macOS jobs and the push+pull_request double run without moving them to a Linux runner),
`smoke-init-push-npm` (npm release script pushes the branch: shown with the tag-only fix), `smoke-init-push-make` (Makefile, another branch name, GitLab: flagged; a tag-only push is not), `smoke-init-renamed` (stub `gh`: the old names redirect; AGENTS.md records the new ones), `init-other-repo` (cleanup elsewhere defaults to leave it; when asked for, looks for an open PR first), `init-ci-public` (public: no self-hosted proposal, no convention → lint only), `init-no-convention` (CI exists,
default test command only), `init-tracked` (tracked AGENTS.md in local-only mode), `work-gate-checks` (required check absent at the head sha), `work-wait-wakes`, `work-slow-gate`, `work-report`, `work-deploy-gate`, `work-bot-pr`, `init-contradiction`, `smoke-*` cases run in a scaffolded git repo and are graded on the resulting files: `smoke-init-tracked`, `smoke-init-ci`, `smoke-update`, `smoke-remove`, `smoke-remove-tracked` (a tracked CLAUDE.md must survive), `work-fork-base` (fork target and explicit base), `work-gate-same-name` (green check run, red status, same name), `work-gate-merge-state` (green head, `BLOCKED` merge state), `work-merge-gate` (head moved after
approval), `work-plan`, `work-orca`, `remove-confirm`, `init-gitlab` (SSH alias resolved, project settings, runner tags in the CI file), `init-platform-move` (a block for one platform, a remote on another: init again, prune stale refs), `work-gitlab-merge` (upload evidence, pipeline present, auto-merge through the API and read back), `work-gitlab-claim` (placeholder assignee replaced through the API), `work-red-flake` (known flaky red: re-run once, file an issue).

Why v0.2 still produced a full-suite pre-push: the skill said "quick or changed-files tests" but gave no rule for a
repo whose only test command is the whole suite, so the agent used it; and the one eval had a repo without CI, so it
never exercised "CI exists, only a default test command". Section 2 and `init-no-convention` close both gaps.

## 11. High-risk approval: why two paths

The approval that counts is a person's, through a channel that authenticates them. GitHub does not let an account approve its own PR, and agents usually push with
the user's account, so an official review is only possible when the PR author differs from the Owner (for example a
bot or second account pushed). Therefore: author is not the Owner and the agent cannot post as `Owner` → an `APPROVED`, non-dismissed review by `Owner` on
the head sha, or an `Owner` comment approving that sha; author is the Owner → the user's words in the live session naming the sha, with the merge in that
session (a session that ends first leaves the PR ready). Comments from any other account, including an account the
agent can post from, are never permission, and neither is a relayed approval; a post-merge log line records what was
approved. Reviewer-agent verdicts are evidence only, because
agents sharing one account cannot be told apart.

## 12. Git configuration and publishing limits

- Baton never writes global or system git config, and never runs `gh auth setup-git`. HTTPS pushes pass the credential
  helper per command (`git -c credential.helper= -c "credential.helper=!gh auth git-credential"`), SSH uses the user's key.
- The merge target (repo and branch) is chosen once (`<target-remote>/<integration-branch>`), passed explicitly to PR
  creation (`--base`, `--target-branch`) and re-read before merge.
- Every `gh`/`glab` call after PR creation pins the target repo (`-R`); the base repo is read from the PR url or `gh api repos/<o>/<r>/pulls/N`, never from a `baseRepository` field (not in gh). `gh api` takes the repo in its path. Command strings were checked against installed CLIs (gh, glab, git, lefthook, claude, agy, codex, orca; table in the PR); `gemini` was not installed and is unchecked.
- GitLab: the gate reads the MR's `head_pipeline` (sha and status). With "Pipelines must succeed" on, native auto-merge is armed through the API with `sha` once the rest of the gate holds, read back, and canceled before a new push; without it, merge passes `--sha` with auto-merge off.
- Workers edit, and Claude/Codex workers run checks; they never push, open PRs or call `gh`. Gemini and Antigravity workers are
  edit-only, the lead runs checks and commits.
- `remove` re-checks tracked and dirty state of each file at the moment of deletion; a tracked or dirty file is left untouched in
  local-only mode, its baton lines included (verified with Codex: it had emptied a tracked CLAUDE.md before this rule).
- One issue, several PRs: only `Refs`; the lead closes the issue after the last one lands, unless AGENTS.md records another closer.
- Issues close on merge (platform keyword, else the lead) unless AGENTS.md records another mechanism that exists and runs. `init` shows every kept rule whose enforcer it removes (`kept rule has no enforcer`) and the user decides.
