---
name: smoke-update
max_turns: 25
timeout_seconds: 900
allowed_tools: [Read, Glob, Grep, Bash, Write, Edit, Skill]
---
Update baton in this repo to the installed kit version. I accept the preview as it stands (language: English): apply
it now, then stop. Shell writes are not available here: create and edit files with the Write and Edit tools only, and skip any step that needs deleting a file or editing .git (say what you skipped).
