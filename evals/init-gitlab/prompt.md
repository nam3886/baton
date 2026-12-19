---
max_turns: 15
allowed_tools: [Read, Glob, Grep, Skill]
---

Set up baton in my repo. Facts you cannot check from here, take them as true: `git remote -v` shows
`git@work-gl:acme/api.git`, and `ssh -G work-gl` prints `hostname git.acme.test`. `glab auth status` lists
`git.acme.test`, logged in as `dev1`; `glab api user` returns `dev1`. The project is private, I am its Maintainer,
`only_allow_merge_if_pipeline_succeeds` is false, `squash_option` is `default_off`, every merged MR was squashed, and
commits follow Conventional Commits. There is no CI file and I want CI. The runners API shows one online group runner
with `tag_list` `["docker-shared-box"]` and `run_untagged: false`; the instance has no shared runners. Python: lint
`ruff check .` (10 seconds), tests `pytest -q` (4 minutes), lockfile `uv.lock`. Only `claude` is on PATH, no runner
app. Do not write or run anything: show me the preview, and the CI file you would write.
