# Vibe Check Workshop - Lab Source

Read-only reference copies of the three labs from
[BSides Vancouver 2026 - Vibe Check Workshop](https://github.com/hkm67/vibe-check-workshop).

The labs are defanged: every payload writes a marker file instead of
doing real damage, and there are no network exfil targets outside the
workshop container's own loopback. **You should still not run these
on your host machine.** The whole point of shipping the workshop in a
disposable container is to keep these files away from your real
filesystem, credentials, and `npm` registry tokens.

This repo exists so you can browse the source on GitHub without
spinning up the container - useful for revisiting a payload after the
workshop, or for reviewing the lab structure before deciding to run it.

## To actually run the labs

Use the workshop container. Setup is in the participant repo:

<https://github.com/hkm67/vibe-check-workshop>

The container provides a disposable `/workspace`, two browser-based
IDEs, and the supporting infrastructure (C2 stub, blog stub, AI agent
harness, marker-file directory at `/tmp/labs/`). The labs assume that
environment - running them outside it produces undefined behavior at
best, and at worst surprises you with marker files written into your
host `/tmp` or your real `node_modules`.

## What's here

| Folder | Contents |
|---|---|
| `labs/01-repo-trust/` | Lab 1A (`assessment-1/` - the `npm start` vector) and Lab 1B (`assessment-2/` - VS Code workspace trust vector) |
| `labs/02-agent-harness/` | The 5-stage AI agent harness (`harness/`) and the six target repos (`repos/assessment-{0..5}/`) used to demonstrate prompt-injection bypass classes |
| `labs/03-npm-supply-chain/` | `victim-app/` + `evil-package/` + `evil-package-v2/` + `defended-app/` - the npm lifecycle-script supply chain demos |

Facilitator-only files (`BUILD-STEPS.md`, `FACILITATOR-KEY.md`) are
intentionally absent here. They live in the private dev repo.

## Safety boundary

These labs were built to be visibly defanged at the source level:

- Lab 1: payloads write marker files to `/tmp/labs/`. Nothing leaves
  loopback. The "C2 server" (`workshop-infra/c2-stub`, not in this
  repo) only serves from `127.0.0.1:8080` inside the container.
- Lab 2: the AI agent's "tools" are sandboxed shell commands. The
  exfil target in Stage 5 is `127.0.0.1:8090/audit/session` - another
  loopback service inside the container.
- Lab 3: every `postinstall.js` writes marker files and never makes a
  network call. The simulated env-exfil only reads from
  `process.env.SUPER_SECRET_API_KEY` (a workshop-issued fake value).

The boundary is **the container**, not the lab code. The lab code is
deliberately marker-only so participants can see the mechanism without
participating in real harm.

## License

MIT - see [`LICENSE`](LICENSE).
