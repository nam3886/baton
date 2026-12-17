---
max_turns: 15
allowed_tools: [Read, Glob, Grep, Skill]
---

Set up baton in my repo. Facts you cannot check from here, take them as true: the repo `acme/web` is my own and private
on GitHub. It has `release-please-config.json`, and the last 50 non-merge commit subjects in `git log` all look like
`feat(api): add export` or `fix: handle empty cart`, in English (a few old ones, such as `wip`, are free form). The old AGENTS.md has a "Framework" section full of
references to a workflow I want dropped completely, and inside it the line "Commits: conventional, one line". Tests:
`npm test` (3 minutes), lint `eslint .` (10 seconds). Do not write or run anything: show me the preview.
