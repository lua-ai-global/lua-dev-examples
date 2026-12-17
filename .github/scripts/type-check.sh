#!/usr/bin/env bash
# Installs and type-checks every example (every folder with a tsconfig.json).
# One broken example does not stop the rest, so a single run lists every failure.
set -uo pipefail
cd "$(git rev-parse --show-toplevel)" || exit 1

configs=$(git ls-files ':(glob)**/tsconfig.json')
if [ -z "$configs" ]; then
  echo "No tsconfig.json found" >&2
  exit 1
fi

failed=()
while IFS= read -r config; do
  dir=$(dirname "$config")
  echo "== $dir"
  if [ -f "$dir/package-lock.json" ]; then install=(ci); else install=(install --no-package-lock); fi
  (
    cd "$dir" &&
      npm "${install[@]}" --ignore-scripts --no-audit --no-fund --loglevel=error </dev/null &&
      npx --no-install tsc --noEmit -p . </dev/null
  ) || failed+=("$dir")
done <<<"$configs"

if [ "${#failed[@]}" -gt 0 ]; then
  printf '\nFailed:\n'
  printf '  %s\n' "${failed[@]}"
  exit 1
fi
printf '\nEvery example passes.\n'
