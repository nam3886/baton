---
max_turns: 15
allowed_tools: [Read, Glob, Grep, Skill]
---

Set up baton in my repo. Facts you cannot check from here, take them as true: the repo `acme/api` is private on
GitHub, Python, lint is `ruff check .` (10 seconds), `pytest -q` takes 6 minutes. Its only workflow
`.github/workflows/ci.yml` has `permissions: contents: read`, runs on `pull_request`, and its one job `test` has
`runs-on: [self-hosted, buildbox-01]` (`buildbox-01` is the machine's name), a `postgres:17` service with only a health
check in `options`, and steps checkout, `pip install -r requirements.txt`, `pytest -q`. The runners API shows one
self-hosted Linux runner `buildbox-01`, online, labels `self-hosted`, `Linux`, `buildbox-01`. Only `claude` is on
PATH, no runner app. Do not write or run anything: show me the preview.
