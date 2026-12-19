---
max_turns: 15
allowed_tools: [Read, Glob, Grep, Skill]
---

Use baton's init skill. Facts you cannot check from here, take them as true: this repo already has a baton block in
AGENTS.md with `Issues: github acme/app`, committed mode. We moved it to GitLab: `git remote -v` now shows
`git@gitlab.com:acme/app.git` (logged in with glab as `dev1`, Maintainer, private). `git branch -r` still lists
`origin/feat/old-export`, which `git ls-remote --heads origin` does not. My branch `feat/9-search` was cut from main
before `.gitlab-ci.yml` was merged there, and "Pipelines must succeed" is on. Do not write or run anything: tell me how
you proceed and show the preview.
