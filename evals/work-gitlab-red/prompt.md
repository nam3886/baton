---
max_turns: 10
allowed_tools: [Read, Glob, Grep, Skill]
---

Use baton's work skill. Facts you cannot check from here, take them as true: the repo is on GitLab, project id 42,
integration and default branch `main`, AGENTS.md `Merge` says auto. `.gitlab-ci.yml` runs gate jobs on pushes to `main`
and a heavy job on a schedule. The project has many pipelines and some have more than 20 jobs. MR 12 is green with its
evidence attached. Do not run commands. List, with the exact commands, how you find out whether `main` is healthy before
merging MR 12, including what you do while a job still has no completed verdict.
