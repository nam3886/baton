---
max_turns: 15
allowed_tools: [Read, Glob, Grep, Skill]
---

Set up baton in my repo. Facts you cannot check from here, take them as true: the repo `acme/lib` is public on GitHub,
its CI runs `npm test` (6 minutes) on `ubuntu-latest`; there is a lint script (10 seconds) and no test-split
convention (no markers, no related-tests tooling). `gh api repos/acme/lib/actions/runners` shows one online
self-hosted runner. Do not write or run anything: show me the preview.
