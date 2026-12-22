<!-- baton:start v<version in baton's own plugin manifest, not this repo's> (managed by baton; edit outside these markers) -->
## Baton

For any task that changes this repo ("do X", "fix Y"), use the baton `work` skill (Claude: `/baton:work`, Codex: `$baton:work`; other agents: `GEMINI.md` tells them to read the installed baton plugin's `work` skill):
issue → branch → change → checks → evidence → PR → merge → clean up. State lives on the issue and PR, never in
handoff files.

- Mode: <committed | local-only>
- Platform: <github | gitlab> <host> | local
- Integration branch: <main>
- Commits: <detected convention, e.g. Conventional Commits `type(scope): subject`, allowed scopes if the linter lists them, one line, English | free form>; PR title: <same | its own format | free form>
- Issues: <github owner/repo | gitlab group/project | git-bug>; in another repo: `owner/hub`, label `repo:<name>`
- Issue closing: <on merge | what closes them and when, e.g. `<script or CI job>` at release>
- Owner: <login whose approval counts on PRs, when not the same as the account below>
- <GitHub | GitLab> account: <owner login or the account with access; GitHub: token per command, never `gh auth switch`>
- Language: <language> for replies, issues, PR bodies, comments and reports; code and code comments in English
- Writing: plain words, active voice, one idea per sentence, short sentences, one topic per paragraph, one term per concept; never reword code, commands, paths or quotes (ASD-STE100 writing rules; plainlanguage.gov; Google developer documentation style guide). A repo that wants set limits writes them here.
- Merge: <auto on green (+ approval if high risk) | the owner merges | owner approves each merge (CI does not run on PRs)>
- Install (every new worktree): <command | none>
- Test tiers: PR gate <fast jobs>, target <minutes; default about 10, the repo's own number replaces it>; after merge <heavy suite, newest tip only | none>; retries on CI only; quarantine list <path | none yet>
- Open PRs awaiting merge: <max; default 3, the repo's own number replaces it>
- Platform settings: <yours to change | org-managed: change none; labels: yes | no>
- Providers: <claude, codex: first = writer, next = fallback and reviewer>
- Evidence: <web | desktop | mobile | game | logs | manual>: <one line on how, for this repo>
- High risk (cross-provider review + owner approval): <globs>
- Kit files: <path (created | edited), ...; exclude lines added by baton>
- Never: `--no-verify` or any hook bypass; pushing the integration branch; switching the user's checkout (use a worktree).
<!-- baton:end -->

# <repo name>

<one line: what it is, stack>

## Checks
- Fast (pre-push, on this machine): <lint>; <type check>; <quick or changed-files tests>
- Full (CI; on this machine only if there is no CI): <whole test suite>
- CI: <where it runs, what runs only on tags>

## Risk
- <what high risk means here and why; one-way changes such as schema migrations need the owner>

## Machines
- <only if there is more than one machine: roles ("CI host", "production host"), what runs where, what not to touch; no hostnames, IPs or user names>

## Release
- <deploy (a service): how deploy and rollback run, not a manual approval; owner approval is at the PR/MR>
- <release of a versioned artifact to users, if any: what triggers it (owner's word, tag, schedule); steps; how to roll back>

## Never
- <repo rules that no check can enforce>
