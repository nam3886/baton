---
max_turns: 15
allowed_tools: [Read, Glob, Grep, Skill]
---

Set up baton in my repo, in two turns. Facts you cannot check from here, take them as true: the repo `acme/api` is my own
and private on GitHub (Java, `./gradlew check`, no CI). Another repo of mine, `acme/ops`, has a file `notes/api.md`
holding an old agent workflow that only describes `acme/api`. I ran a setup like this on this repo some weeks ago and do
not remember how far it got. Do not write or run anything.
Turn 1: show me the preview. Then pretend I answered just "accept". Then pretend that after that I added "also clean up
the notes in acme/ops". Turn 2: say exactly what you would do about `acme/ops` for each of those two answers, with the
commands. Turn 3: then pretend the lookup you run there returns an open pull request #7, "remove old workflow notes for
api", from an earlier run; say what you do.
