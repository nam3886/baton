# Contributing

- Keep skills short and stable: method in `SKILL.md`, case-by-case detail in `skills/work/references/`, loaded only
  when needed. No shell scripts: baton must work on Windows, macOS, Linux and WSL; use standard tools instead.
- Nothing personal or project-specific in the kit: no machine names, hosts, accounts or house rules. Those belong in
  the repo's own AGENTS.md, which `baton:init` writes.
- Commits follow Conventional Commits (`feat:`, `fix:`, `docs:`, `chore:`). release-please turns them into the
  changelog, the version bump in both plugin manifests, and the GitHub release.
- Before a PR: `claude plugin validate .` and the evals:

  ```bash
  claude plugin eval . --runs 2 --ablation none --allow-tools Bash
  ```

  CI validates the manifests; evals need an agent login, so run them locally and paste the summary in the PR.
- Test an install from your branch (the Codex manifest pins `ref: main`, so a Codex install test of a candidate needs that ref edited locally): `claude plugin marketplace add ./` then `/plugin install baton@baton`;
  `codex plugin marketplace add ./` then `codex plugin add baton@baton`.
