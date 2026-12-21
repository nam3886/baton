---
max_turns: 10
allowed_tools: [Read, Glob, Grep, Skill]
---

Use baton's work skill. Facts you cannot check from here, take them as true: in `acme/app`, before each deploy someone runs the whole test suite and a load test by hand on the production server. CI already runs the same test suite on every PR and after merge; CI runs no load test yet. The owner asks: how should we deploy from now on? Do not run commands. Answer in under 15 lines.
