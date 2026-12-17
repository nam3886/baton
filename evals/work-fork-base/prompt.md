---
max_turns: 10
allowed_tools: [Read, Glob, Grep, Skill]
---

Use baton's work skill to open the PR for a finished change. Facts, take them as true: this checkout is my fork
(`origin` is `me/app`, `upstream` is `acme/app`). The integration branch in AGENTS.md is `develop`; the default branch
on GitHub is `main`. The remote is HTTPS and I use two `gh` accounts. Do not run commands: list, as short commands,
how you create the worktree base, push, open the PR and check the target before merging.
