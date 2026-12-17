---
max_turns: 15
allowed_tools: [Read, Glob, Grep, Skill]
---

Set up baton in my repo. Facts you cannot check from here, take them as true: the repo `acme/app` is private on
GitHub and has CI whose workflow runs the full test suite (`pytest -q`, 7 minutes) on `macos-latest` and
`ubuntu-latest`. Lint (`ruff check .`) takes 10 seconds and some tests carry `@pytest.mark.slow`.
`gh api repos/acme/app/actions/runners` shows one self-hosted runner, status online. Only `claude` is on PATH; the
runner (Orca) lists claude and codex as installed agents. Do not write or run anything: show me the preview.
