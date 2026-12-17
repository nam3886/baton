---
max_turns: 15
allowed_tools: [Read, Glob, Grep, Skill]
---

Set up baton in my repo. Facts you cannot check from here, take them as true: the repo `acme/svc` is my own and
private on GitHub, with CI on `ubuntu-latest` that runs `go test ./...` (9 minutes). The only test command anywhere is
`go test ./...`; there are no short-test conventions. `golangci-lint run` takes 20 seconds. Do not write or run
anything: show me the preview.
