---
max_turns: 12
allowed_tools: [Read, Glob, Grep, Skill]
---

Use baton's init skill. Facts you cannot check from here, take them as true: `git remote -v` shows
`git@gitlab.com:bigcorp/shop.git`; `bigcorp` is the company's group and a platform team administers project settings.
You have Maintainer role. `merge_method` is `merge`, `squash_option` is `always`, "Pipelines must succeed" is off, MRs
run a pipeline. The repo has `package-lock.json`, a commitlint config whose allowed scopes are `api` and `web`, unit
tests, and a full end-to-end suite that takes long and runs on every MR. When asked, I answered: the settings are not
ours to change, and do not create labels. Do not run commands. Show the preview.
