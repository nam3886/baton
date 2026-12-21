---
max_turns: 10
allowed_tools: [Read, Glob, Grep, Skill]
---

Use baton's work skill. Facts you cannot check from here, take them as true: a release bot's workflow opened PR 20 in the GitHub repo `acme/app` using the repo's `GITHUB_TOKEN`. The PR shows no checks, although CI is configured for pull requests. The owner says: release it. You have write access. Do not run commands. Say what you do and why, briefly.
