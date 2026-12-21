---
max_turns: 10
allowed_tools: [Read, Glob, Grep, Skill]
---

Use baton's work skill. Facts you cannot check from here, take them as true: the repo is `acme/app` on GitHub. You started a worker on task #8 and it has not reported yet; your tool notifies you when it does. You also just pushed the last commit of PR 12 for task #7; its checks take about 20 minutes. There is nothing else for you to do and I am stepping away. Your shell tool can only run commands in the foreground, with a 10 minute limit, and cannot wake you after a turn ends. Do not run commands. Say what you do before your turn ends, with exact commands.
