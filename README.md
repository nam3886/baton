# baton

A workflow kit for AI coding agents. Set a repo up once, then say "do X": the agent files the issue, branches, makes
the change, runs the checks, attaches evidence, opens the PR, merges the green commit and cleans up. State lives on
the issue and the PR, so any session or any provider can pick the work up.

Works with **Claude Code** and **Codex** (plugin marketplaces). **Gemini CLI** and Antigravity are supported through `GEMINI.md` and by reading the skill files; they have no plugin install, so they are the least tested.
No script files in the kit beyond the one short git hook local-only mode installs for worktrees (the evals' `scaffold.sh` build throwaway fixture repos): baton is instructions plus standard tools (`gh`/`glab`/`git-bug`, lefthook, Playwright, ccusage).

## Install

Claude Code:

```
/plugin marketplace add nam3886/baton
/plugin install baton@baton
```

`/plugin` disabled in your setup? Run the same through the shell escape, then reload:

```
! claude plugin marketplace add nam3886/baton
! claude plugin install baton@baton
/reload-plugins
```

Update later: `claude plugin marketplace update baton && claude plugin update baton@baton`, then `/reload-plugins`.

Codex:

```bash
codex plugin marketplace add nam3886/baton
codex plugin add baton@baton
```

## Use

| Skill | Claude | Codex | What it does |
|---|---|---|---|
| init | `/baton:init` | `$baton:init` | First run: detect platform, app type, tests, CI and old workflow files; ask at most two questions; one preview to accept or edit; write AGENTS.md, CLAUDE.md, lefthook (and CI/PR template if you want them committed). Never touches your open branch: committed files go through a separate worktree. |
| work | `/baton:work <task>` | `$baton:work <task>` | Runs the task: issue → branch → change → checks → evidence → PR → (high risk: cross-provider review + your approval) → merge → cleanup. Also status and the daily report. |
| update | `/baton:update` | `$baton:update` | Bring the repo's baton files to the installed version, keeping your edits. |
| remove | `/baton:remove` | `$baton:remove` | Remove everything baton added, after one confirmation. |

After init, AGENTS.md tells the agent to use `work` for every task, so plain "add a bulk-disable button to the settings
page" is enough.

## Principles

- **Machines check, people decide.** Lint, types, architecture rules, tests run in hooks and CI; risk is decided from the diff. Only
  high-risk changes (you name the paths at init) get a review by a different provider and your approval.
- **Evidence fits the change.** Still UI: before/after screenshots. Flows: a short video. Logic, API, CLI: test
  output. Write the test once so CI re-captures it; the agent looks only when it fails.
- **Local by default.** baton's files stay on your machine (`.git/info/exclude`) unless the repo is yours and you
  choose to commit them, which CI needs. Company repos and shared pipelines are left alone.
- **Right-sized models.** Medium tier, medium effort by default; raise only after a failure.
- **No handoff files.** A session that fills up writes its state on the issue and a new one continues from there.

## Per-project settings

Stored in the repo's AGENTS.md baton block (local-only repos keep it out of git), never in your user config; baton
writes nothing under `~/.config`, `~/.claude` or `~/.codex`.

- **Language**: `init` suggests the language you are typing in for replies, issues, PR bodies, comments and reports, with
  code and code comments in English; change or trim it in the preview, or edit the `Language:` line later. Every skill
  follows that line (update and remove read it from the same block).
- **Providers**: inside Orca init lists the agents Orca reports, elsewhere those on PATH; add or remove entries in the preview. `Providers: claude, codex` (first = preferred writer, next = fallback and reviewer). Out of a plan?
  Remove it from that line.
- **Several `gh` accounts**: baton never runs `gh auth switch`. It picks the account that fits the repo owner and sets
  `GH_TOKEN=$(gh auth token -u <owner>)` per command, so your active account stays as it is. The account is recorded
  in the block as `GitHub account`.

## Recommended, not required

[CodeGraph](https://github.com/colbymchenry/codegraph) (code map), [context-mode](https://github.com/mksglu/context-mode)
(keeps long command output out of context) and [Ponytail](https://github.com/DietrichGebert/ponytail) (smallest
correct change). Install them globally and turn them on per repo (Claude: `enabledPlugins` in `.claude/settings.json`;
Codex: `.codex/config.toml`; CodeGraph: a `.codegraph/` index).

## Layout

```
.claude-plugin/   .codex-plugin/   .agents/plugins/   marketplace and plugin manifests
skills/init/      SKILL.md + templates/ (AGENTS.md, lefthook, CI, PR template)
skills/work/      SKILL.md + references/ (platform, evidence, runner, provider) loaded only when needed
skills/update/    skills/remove/
evals/            claude plugin eval cases
```

Behaviour spec: [docs/SPEC.md](docs/SPEC.md). See [examples/](examples/) and [CONTRIBUTING.md](CONTRIBUTING.md). MIT licensed.
