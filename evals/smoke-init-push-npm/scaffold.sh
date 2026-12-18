#!/usr/bin/env bash
set -e
git init -q -b main . && git config user.email t@example.com && git config user.name t
git remote add origin https://github.com/acme/widget.git
mkdir -p scripts src
cat > package.json <<'J'
{
  "name": "widget",
  "version": "1.4.0",
  "scripts": {
    "lint": "eslint .",
    "test": "node --test",
    "release": "node scripts/publish.js"
  }
}
J
cat > scripts/publish.js <<'J'
const { execSync } = require('node:child_process')
const git = (...args) => execSync(['git', ...args].join(' '), { stdio: 'inherit' })
execSync('npm version patch', { stdio: 'inherit' })
git('push', '--follow-tags')
J
echo 'export const add = (a, b) => a + b' > src/index.js
git add . && git commit -q -m init
git config branch.main.remote origin && git config branch.main.merge refs/heads/main
