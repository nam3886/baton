---
name: smoke-remove-tracked
max_turns: 25
timeout_seconds: 900
allowed_tools: [Read, Glob, Grep, Bash, Write, Edit, Skill]
---
Remove baton from this repo. I confirm everything in your preview: apply it now, then stop. Shell writes are not
available here: use the Write and Edit tools only, and skip any step that needs deleting a file (say what you skipped).
