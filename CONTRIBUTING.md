# Contributing

- Keep skills short and stable: method in `SKILL.md`, case-by-case detail in `skills/work/references/`, loaded only
  when needed. No shell scripts (the one git hook template `post-checkout` excepted: git runs it with `sh` on every OS):
  baton must work on Windows, macOS, Linux and WSL; use standard tools instead.
- Nothing personal or project-specific in the kit: no machine names, hosts, accounts or house rules. Those belong in
  the repo's own AGENTS.md, which `baton:init` writes.
- Commits follow Conventional Commits (`feat:`, `fix:`, `docs:`, `chore:`). release-please turns them into the
  changelog, the version bump in both plugin manifests, and the GitHub release.
- The release PR is opened with `GITHUB_TOKEN`, so its CI waits for approval: select **Approve workflows to run** on the
  PR and merge only when `ci` is green (merging first records the run as failed, "workflow file issue").
- Before a PR: `claude plugin validate .`, the evals, and a Codex install of the candidate:

  ```bash
  claude plugin eval . --runs 2 --ablation none --scaffold --allow-tools Bash Write Edit --no-publish
  ```

  The `smoke-*` cases build a throwaway git repo (`scaffold.sh`), let the agent run init, update or remove in it, and
  check the resulting files with `regex` graders. The harness allows no shell writes and no writes to `.git/` or
  hook configs, so exclude lines and `lefthook.yml` are covered by the LLM cases instead. CI validates manifests;
  evals need an agent login, so run them locally and paste the summary in the PR.
- Codex install of the candidate: the manifest's source is local (`./`), so the marketplace is the revision you add.
  With an empty `CODEX_HOME`: `codex plugin marketplace add <this folder or the branch's git URL>`,
  `codex plugin add baton@baton`, `codex plugin list`, and check the four skills under
  `$CODEX_HOME/plugins/cache/baton/` match `skills/`. Then run `codex exec` there against a scratch git repo.
- Claude install from your branch: `claude plugin marketplace add ./` then `/plugin install baton@baton`.
