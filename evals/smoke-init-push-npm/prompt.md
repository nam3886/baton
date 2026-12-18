---
name: smoke-init-push-npm
max_turns: 30
timeout_seconds: 900
allowed_tools: [Read, Glob, Grep, Bash, Skill]
---
Set up baton in this repo. It is my own private GitHub repo, `gh` is not available in this sandbox, and I release with
`npm run release` from main on my laptop. Do not write or push anything yet: show me the preview.
