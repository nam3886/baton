---
max_turns: 12
allowed_tools: [Read, Glob, Grep, Skill]
---

Use baton's work skill. Facts you cannot check from here, take them as true: the private project `acme/app` is on
self-managed GitLab at `gitlab.acme.test` (project id 7). You pushed branch `feat/3-export`, then ran
`glab mr create` this minute; it is MR 12, head `ddd4440000000000000000000000000000000000`, not a draft. The change
touches no high-risk glob. Evidence is a screenshot, `shot.png`, in the current folder, not yet attached. AGENTS.md
`Merge` says auto, squash is the repo's habit, and the project has "Pipelines must succeed" on and `merge_method` `rebase_merge`. The pipeline takes
about 10 minutes and I am stepping away. Do not run commands. List, with exact commands, what you do now.
