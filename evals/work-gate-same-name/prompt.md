---
max_turns: 10
allowed_tools: [Read, Glob, Grep, Skill]
---

Use baton's work skill. Facts you cannot check from here, take them as true: PR 14 changes only documentation (no
high-risk glob). Its head is `ddd444`. AGENTS.md `Merge` says auto. The branch ruleset requires the check `build`. At
`ddd444` the check-runs API lists one run named `build` from GitHub Actions with conclusion `success`, and the commit
status API lists a status with context `build` and state `failure` (posted by an external CI). Do not run commands. Tell
me, as a short list, what you do next and whether you merge now.
