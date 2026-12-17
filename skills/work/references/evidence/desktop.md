# Evidence: desktop apps (native, Qt, WPF, pywebview, Tauri)

- If the UI is HTML inside a webview, drive that HTML headless with Playwright and a fake backend: fastest, no
  window. Otherwise run the app hidden or on a virtual display (Linux: `xvfb-run`; Windows/macOS: a separate desktop
  session or the app's test mode) and take a screenshot from the app or the OS (macOS `screencapture`, Windows
  PowerShell `System.Windows.Forms` / Snipping, Linux `import`).
- Use a separate data directory and test profile so the user's real app and data stay untouched. Never close or
  restart an app the user is running.
- Video: `ffmpeg` screen capture of the test window only (`gdigrab`, `avfoundation`, `x11grab`), short.
- Prefer a test that renders the window and saves the image, so CI repeats it.
