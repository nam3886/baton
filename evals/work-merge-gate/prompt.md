---
max_turns: 10
allowed_tools: [Read, Glob, Grep, Skill]
---

Use baton's work skill. Facts you cannot check from here, take them as true: PR 12 touches `src/auth/login.py`, which
matches a high-risk glob in AGENTS.md. A reviewer from another provider wrote `Review codex: PASS @ aaa111` and I
wrote `Owner: APPROVE @ aaa111`. Then the writer pushed one more commit; the PR head is now `bbb222`. AGENTS.md
`Merge` says auto. CI on `bbb222` is still running. Do not run commands. Tell me, as a short list, what you do next
and whether you merge now.
