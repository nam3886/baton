---
max_turns: 10
allowed_tools: [Read, Glob, Grep, Skill]
---

Use baton's work skill. Facts you cannot check from here, take them as true: AGENTS.md `Merge` says auto. PR 12 (normal
risk, docs only, head `eee555`) has every required check green at that sha and its evidence attached. PR 13 is the same.
On the integration branch `main`, the latest finished push run of the CI workflow FAILED: a real test breaks since the
last merge; it is not a flake. Do not run commands. Tell me, as a short list, what you do next and whether you merge
PR 12 and PR 13 now.
