#!/usr/bin/env bash
# Fails when a user-facing app changed but its user guide did not.
#
# Usage: check-docs.sh <base-ref> <app-path>=<docs-path> [<app-path>=<docs-path> ...]
#   e.g. check-docs.sh origin/main apps/web=apps/web/content/docs apps/admin=docs-site/content/admin
#
# Set DOCS_SKIP=1 to skip (for example from a "no-docs-needed" pull request label).
# Changes to tests, stories and the docs folder itself never count as app changes.
# Installed by the user-guide-generator skill.

set -euo pipefail

if [ "$#" -lt 2 ]; then
  echo "Usage: $0 <base-ref> <app-path>=<docs-path> [...]" >&2
  exit 2
fi

if [ "${DOCS_SKIP:-0}" = "1" ]; then
  echo "Docs check skipped (no-docs-needed)."
  exit 0
fi

base="$1"
shift

changed="$(git diff --name-only "${base}...HEAD")"
ignore='(\.test\.|\.spec\.|__tests__/|/tests?/|/e2e/|\.stories\.|\.snap$)'
fail=0

for pair in "$@"; do
  app="${pair%%=*}"
  docs="${pair#*=}"
  app="${app%/}"
  docs="${docs%/}"

  # Paths that start with the app path, minus its docs folder and ignored files.
  app_changes="$(printf '%s\n' "$changed" \
    | awk -v a="${app}/" -v d="${docs}/" 'index($0, a) == 1 && index($0, d) != 1' \
    | grep -v -E "$ignore" || true)"
  docs_changes="$(printf '%s\n' "$changed" | awk -v d="${docs}/" 'index($0, d) == 1' || true)"

  if [ -n "$app_changes" ] && [ -z "$docs_changes" ]; then
    echo "::error::${app} changed but its user guide (${docs}) did not."
    echo "Update the user guide (see .user-guide/standard.md), or add the no-docs-needed label if users cannot see this change."
    echo "Changed files:"
    printf '%s\n' "$app_changes" | sed 's/^/  /'
    fail=1
  elif [ -n "$app_changes" ]; then
    echo "OK: ${app} changed and ${docs} was updated."
  fi
done

if [ "$fail" -eq 0 ]; then
  echo "Docs check passed."
fi
exit "$fail"
