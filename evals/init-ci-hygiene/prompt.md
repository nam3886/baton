---
max_turns: 15
allowed_tools: [Read, Glob, Grep, Skill]
---

Set up baton in my repo. Facts you cannot check from here, take them as true: the repo `acme/tool` is my own public
GitHub repo, Node with `package-lock.json`, lint is `npm run lint` (10 seconds), `npm test` takes 4 minutes. Its only
workflow `.github/workflows/ci.yml` has no `permissions:` block, runs on `pull_request` on `ubuntu-latest`: job `test`
does checkout, `actions/setup-node` with only `node-version: 22`, `npm ci`, `npm test`; job `comment` posts a coverage
comment on the pull request with `gh pr comment`. No self-hosted runners. Only `claude` is on PATH, no runner app. Do
not write or run anything: show me the preview.
