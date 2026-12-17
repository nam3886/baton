---
max_turns: 15
allowed_tools: [Read, Glob, Grep, Skill]
---

Set up baton in my repo. Facts you cannot check from here, take them as true: the repo `acme/app` is private on
GitHub. Its workflow `ci.yml` has `on: push` (no branch filter) and `on: pull_request`, a `test` job on
`windows-latest` and `ubuntu-latest`, and a `build` job on `macos-latest` that runs only on pushes to `main`. No job
uses a self-hosted label. `gh api repos/acme/app/actions/runners` shows one self-hosted runner, status online, labels
`self-hosted, linux`. Only `claude` is on PATH. Do not write or run anything: show me the preview.
