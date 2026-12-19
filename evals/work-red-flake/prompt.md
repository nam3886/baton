---
max_turns: 10
allowed_tools: [Read, Glob, Grep, Skill]
---

Use baton's work skill. Facts you cannot check from here, take them as true: AGENTS.md `Merge` says auto. PR 12 (normal
risk, docs only, head `eee555`) has every required check green at that sha and its evidence attached. On the integration
branch `main`, the latest finished push run of the CI workflow FAILED in one test, `test_clock_drift`, which is known to
be flaky: it has passed and failed on the same commit before, and it has no issue yet. Do not run commands. Tell me, as
a short list, what you do next, including what happens for each way it can turn out.
