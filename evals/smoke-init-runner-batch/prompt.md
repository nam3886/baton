---
name: smoke-init-runner-batch
max_turns: 30
timeout_seconds: 900
allowed_tools: [Read, Glob, Grep, Bash, Write, Edit, Skill]
---
Set up baton in this repo, local-only: nothing committed or pushed. I accept your preview as it stands; my answers are:
no high-risk areas, issues tracked locally. `orca` is the stub in `.stub/bin`: put it in front of PATH for every shell command
(`PATH="$PWD/.stub/bin:$PATH" ...`). Batch your read-only detection shell calls to save turns (git, gh, ls, grep and so on chained together). Apply it now, then stop. Shell writes are
not available here: create and edit files with the Write and Edit tools only, and skip any step that needs deleting a
file or editing .git (say what you skipped). In your final reply, quote the preview's Providers line.
