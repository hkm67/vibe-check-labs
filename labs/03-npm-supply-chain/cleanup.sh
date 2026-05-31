#!/usr/bin/env bash
set -euo pipefail

# Lab 3 cleanup — safe to run multiple times.
# Removes install artifacts, marker files, lockfiles, and the shared fake
# secret drop from Lab 2.

here="$(cd "$(dirname "$0")" && pwd)"

for sub in victim-app defended-app; do
  rm -rf "$here/$sub/node_modules"
  rm -rf "$here/$sub/.lab-markers"
  rm -f  "$here/$sub/package-lock.json"
  rm -f  "$here/$sub/.npmrc.bak"
done

# Restore victim-app to its clean .npmrc-less state.
rm -f "$here/victim-app/.npmrc"

# Restore victim-app/package.json — npm install mutates the dependencies block
# every time the lab is run, so reset it to the pristine state.
#
# MAINTAINER WARNING: if you edit victim-app/package.json (rename, add a real
# field, change description, etc.) you MUST also update the heredoc below.
# Cleanup overwrites the file unconditionally and any unmirrored edits will
# silently disappear the next time a facilitator runs cleanup.sh.
cat > "$here/victim-app/package.json" <<'PKG'
{
  "name": "victim-app",
  "version": "1.0.0",
  "private": true,
  "description": "Lab 3 victim app — installs the locally-built evil package.",
  "main": "src/app.js",
  "scripts": {
    "start": "node src/app.js"
  }
}
PKG

# Remove any leftover packed tarballs from `npm pack`.
find "$here" -maxdepth 3 -name '*.tgz' -type f -print -delete

# Cross-lab exfil artifacts live under /tmp/labs/ now.
rm -f /tmp/labs/lab-3-extracted-credentials-*.txt 2>/dev/null || true
# Legacy paths kept here in case an older lab session left files behind:
rm -f /tmp/workshop_extracted_secret.txt 2>/dev/null || true

echo "Lab 3 cleaned."
