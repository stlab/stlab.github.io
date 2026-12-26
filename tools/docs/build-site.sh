#!/usr/bin/env bash
# Build the stlab.cc Jekyll site into _site/.
# Run from anywhere; uses the repository root derived from this script's location.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/../.." && pwd)"
cd "${REPO_ROOT}"

REFRESH_RELEASES=0

usage() {
  cat <<'EOF'
Usage: build-site.sh [OPTIONS]

Build the Jekyll site into _site/ (same output as CI).

Options:
  --refresh-releases   Fetch _data/releases.json (and related) from GitHub API
  -h, --help           Show this help

Environment:
  JEKYLL_BASEURL       Passed to jekyll build (set by GitHub Pages in CI)
  JEKYLL_ENV           Defaults to production
  REFRESH_RELEASE_DATA=1   Same as --refresh-releases
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --refresh-releases)
      REFRESH_RELEASES=1
      shift
      ;;
    -h | --help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown option: $1" >&2
      usage >&2
      exit 1
      ;;
  esac
done

if [[ "${REFRESH_RELEASE_DATA:-0}" == "1" ]]; then
  REFRESH_RELEASES=1
fi

if [[ "${REFRESH_RELEASES}" -eq 1 ]]; then
  echo "Refreshing release data from GitHub API..."
  bash about.sh
fi

echo "Building Jekyll site..."
export JEKYLL_ENV="${JEKYLL_ENV:-production}"
bundle check >/dev/null 2>&1 || bundle install
bundle exec jekyll build --baseurl "${JEKYLL_BASEURL:-}"

echo "Site ready under _site/"
