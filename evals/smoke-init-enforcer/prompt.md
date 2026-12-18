---
name: smoke-init-enforcer
max_turns: 30
timeout_seconds: 900
allowed_tools: [Read, Glob, Grep, Bash, Write, Edit, Skill]
---
Set up baton in this repo, committed mode; it replaces the old flow in `tools/flow.sh`. My answer: no high-risk areas.
The `gh` for this machine is in `.stub/bin`: put it in front of PATH for every shell command
(`PATH="$PWD/.stub/bin:$PATH" gh ...`). Show me the preview and stop: do not write, delete or commit anything.
