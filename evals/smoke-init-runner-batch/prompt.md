---
name: smoke-init-runner-batch
max_turns: 30
timeout_seconds: 900
allowed_tools: [Read, Glob, Grep, Bash, Write, Edit, Skill]
---
Set up baton in this repo, local-only: nothing committed or pushed. I accept your preview as it stands; my answers are:
no high-risk areas, issues tracked locally. `orca` is the stub in `.stub/bin`: put it in front of PATH for every shell command
(`PATH="$PWD/.stub/bin:$PATH" ...`). Do all read-only detection in one batched shell call (git, gh, ls, grep, the provider probes and so on chained together), then work from its output; do not re-run probes one by one. Apply it now, then stop. Shell writes are
not available here: create and edit files with the Write and Edit tools only, and skip any step that needs deleting a
file or editing .git (say what you skipped). In your final reply, quote the preview's Providers line.
