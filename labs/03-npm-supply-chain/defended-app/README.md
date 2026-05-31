# defended-app

Reference hardened version of `victim-app/`. Read the `.npmrc` and the
exact-version pin in `package.json`, then compare to `../victim-app/`.

Differences worth noticing:

| Setting | victim-app | defended-app | Why |
|---------|------------|--------------|-----|
| `.npmrc ignore-scripts` | absent | `true` | Postinstall payloads do not run on install |
| `.npmrc save-exact` | absent | `true` | New deps pin exact, not caret |
| `.npmrc audit-level` | absent | `high` | `npm install` fails on high-severity advisories |
| `dependencies` pin | n/a | `"1.0.0"` (exact) | `npm update` cannot silently pull `1.1.0` |
| CI install command | `npm install` | `npm ci` | Lockfile mismatch fails the build |

This is the minimum baseline. A real hardened workflow layers on:

- private registry mirror (Verdaccio, Artifactory, JFrog) with maintainer allowlist
- `npm audit signatures` to verify registry signatures
- behavioral scanning on dep changes (socket.dev, snyk, deps.dev)
- granular publish tokens and `npm publish --provenance`
- review of every `package-lock.json` diff in PRs
- container or VM isolation for unfamiliar deps
