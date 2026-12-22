---
max_turns: 10
allowed_tools: [Read, Glob, Grep, Skill]
---

Use baton's update skill. Facts you cannot check from here, take them as true: `acme/app` is in committed mode with a baton block from an older version; the block says the integration branch is `develop` and the high-risk paths are `db/**`; the owner added their own section "Release" outside the markers and hand-edited the CI file baton created. The owner asks: rebuild baton here from scratch. Do not run commands. Say what you will do, in under 20 lines.
