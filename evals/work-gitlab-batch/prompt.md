---
max_turns: 12
allowed_tools: [Read, Glob, Grep, Skill]
---

Use baton's work skill. Facts you cannot check from here, take them as true: the private project `acme/app` is on
gitlab.com Free (project id 7), integration branch `main`, `merge_method` `rebase_merge`, `squash_option` `default_on`,
"Pipelines must succeed" on. AGENTS.md `Merge` says auto. MRs 4, 5, 6 and 7 are all normal risk, green at their head
sha with evidence attached, and each is behind `main`. I want all four in without running a pipeline per rebase. Do not
run commands. List, with the commands, what you do, including what happens if the combined pipeline fails, or if another commit lands on `main` while it runs.
