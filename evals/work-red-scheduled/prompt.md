---
max_turns: 10
allowed_tools: [Read, Glob, Grep, Skill]
---

Use baton's work skill. Facts you cannot check from here, take them as true: `acme/app` is on GitHub, integration and
default branch `main`, AGENTS.md `Merge` says auto. `ci.yml` runs on pushes to `main`; `heavy.yml` runs the heavy suite
on a schedule only. PR 12 (normal risk, head `eee555`) has every required check green at that sha and its evidence
attached. Do not run commands. List, with the exact commands, how you find out whether `main` is healthy before merging
PR 12, including what you do if the latest few dozen runs you list were all cancelled or skipped.
