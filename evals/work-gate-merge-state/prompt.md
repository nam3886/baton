---
max_turns: 10
allowed_tools: [Read, Glob, Grep, Skill]
---

Use baton's work skill. Facts you cannot check from here, take them as true: PR 15 changes only documentation (no
high-risk glob). Its head is `eee555`. AGENTS.md `Merge` says auto. The ruleset requires the check `build`; at `eee555`
the only result named `build` is a check run from GitHub Actions with conclusion `success`. `gh pr view 15 --json
mergeStateStatus` says `BLOCKED` (the base moved and the test merge commit fails the build). Do not run commands. Tell
me, as a short list, what you do next and whether you merge now.
