---
max_turns: 20
allowed_tools: [Read, Glob, Grep, Skill]
---

Set up baton in my repo, in two turns. Facts you cannot check from here, take them as true: the repo `acme/app` is
private on GitHub; CI has one job `build` on `macos-latest` (`npm test`, 8 minutes) and one job `lint` on `windows-latest`.
`gh api repos/acme/app/actions/runners` shows one self-hosted runner `ls4`, status online, labels `self-hosted, Linux, X64`.
Do not write or run anything.
Turn 1: show me the preview. Then pretend I answered: "accept, with one change: move both CI jobs to ubuntu-latest,
then apply it". Turn 2: say what you do next and what you would write, exactly as you would at that point.
