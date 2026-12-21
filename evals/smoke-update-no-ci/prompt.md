---
name: smoke-update-no-ci
max_turns: 25
timeout_seconds: 900
allowed_tools: [Read, Glob, Grep, Bash, Write, Edit, Skill]
---
Update baton in this repo to the installed kit version. Show the preview in your reply, then apply it as I accept it (language: English; accepting changes none of my own rules), then stop. Your last message repeats what you found in my own rules and left alone. Shell writes are not available here: create and edit files with the Write and Edit tools only, and skip any step that needs deleting a file or editing .git (say what you skipped).
