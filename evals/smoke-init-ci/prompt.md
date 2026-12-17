---
name: smoke-init-ci
max_turns: 30
timeout_seconds: 900
allowed_tools: [Read, Glob, Grep, Bash, Write, Edit, Skill]
---
Set up baton in this repo, local-only: nothing committed or pushed, CI left as it is. I accept your preview as it
stands; my answers are: no high-risk areas, issues tracked locally. Apply it now, then stop. Shell writes are not available here: create and edit files with the Write and Edit tools only, and skip any step that needs deleting a file or editing .git (say what you skipped). The full pytest suite
takes ten minutes on this project.
