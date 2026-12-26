#!/usr/bin/env bash
# Live preview: build the site once, then Jekyll watch + browser-sync on _site/.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/../.." && pwd)"
cd "${REPO_ROOT}"

"${SCRIPT_DIR}/build-site.sh"

bundle exec jekyll build --watch --incremental &
sleep 10
browser-sync start --config bs-config.js
