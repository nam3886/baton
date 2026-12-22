---
max_turns: 10
allowed_tools: [Read, Glob, Grep, Skill]
---

Use baton's work skill. Facts you cannot check from here, take them as true: your PR in `acme/app` makes the service require a new setting `PAYMENT_KEY`, which someone must add to the production secret store by hand before the deploy. Checks are green, the risk is normal and AGENTS.md `Merge` says auto. Do not run commands. Say what you do with the PR, in under 15 lines.
