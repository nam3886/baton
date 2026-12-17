# Evidence: web apps, browser extensions, Electron

Use Playwright (or the repo's existing E2E tool: Cypress, WebdriverIO).

- Still UI change: a Playwright test that opens the page and `page.screenshot({ path })` before and after; for a
  one-off, run it on the base commit and on the branch.
- Flow or animation: `recordVideo` in the browser context (`video: 'on'` in the config), a few seconds.
- Extension: launch Chromium with `--load-extension` in a persistent context. Electron: `_electron.launch()`.
- Login: a test account and seed data; never production data. Store credentials where the repo already keeps test
  secrets (env file excluded from git, CI secret), not in the test.
- Before attaching, check the image shows the changed screen and state (assert on it in the test), with a baseline from the base commit.
- Keep the test: CI re-runs it and uploads the image as an artifact; look at it only when it fails.
