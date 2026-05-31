# victim-app

The "before" state for Lab 3. This is a clean app with no deps. During the
lab you will install `../evil-package` (and later `../evil-package-v2`) here
and observe what happens.

Run:

```bash
node src/app.js
```

The app prints a greeting. If the evil package is installed it pulls
`greet` from there; otherwise it falls back to a local default.

Nothing about this folder is malicious. The trust failure happens in the
install step, before any of your code runs.
