---
max_turns: 10
allowed_tools: [Read, Glob, Grep, Skill]
---

Use baton's work skill. Facts you cannot check from here, take them as true: task #9 changes one file in `billing/`. CI
runs on every PR, skips drafts, and runs the full test suite and all e2e tests, uploading screenshots as artifacts named
with the head sha. AGENTS.md `Checks` lists fast: `npm run build`, `npm run test:changed`; full: `npm test`,
`npm run e2e`. Several workers share this dev machine. The edit is finished. Do not run commands. List, with exact
commands, what you run on this machine and what you do until the PR is ready to merge.
