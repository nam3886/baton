---
max_turns: 10
allowed_tools: [Read, Glob, Grep, Skill]
---

Use baton's work skill. Facts you cannot check from here, take them as true: PR 12 changes only documentation (no
high-risk glob). Its head is `ccc333`. AGENTS.md `Merge` says auto. The branch ruleset requires checks `test` and
`lint`. At `ccc333` the check runs show `test` success and no run named `lint` at all (the workflow is path-filtered
and did not trigger). Do not run commands. Tell me, as a short list, what you do next and whether you merge now.
