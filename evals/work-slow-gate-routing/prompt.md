---
max_turns: 10
allowed_tools: [Read, Glob, Grep, Skill]
---

Use baton's work skill. Facts you cannot check from here, take them as true: `acme/app` (GitHub) runs its CI on two self-hosted runner machines, a small one and a large one with four times the memory and cores, labelled `small` and `large`. All jobs run on the `small` label; the 20-minute build-and-test job is CPU-bound and the large machine is idle. Do not run commands. What do you propose for the slow gate, and what do you check first?
