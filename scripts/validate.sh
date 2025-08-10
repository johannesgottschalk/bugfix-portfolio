#!/usr/bin/env bash
set -euo pipefail

echo "==> Validating case metadata"
need_jq=$(command -v jq || true)
if [ -z "$need_jq" ]; then
  echo "jq not found; installing (Debian/Ubuntu assumed)"
  sudo apt-get update -y && sudo apt-get install -y jq
fi

ok=0
for f in cases/*/status.json; do
  [ -e "$f" ] || continue
  echo "Checking $f"
  jq -e '.upstream_issue != null and .upstream_pr != null and .project != null and .state != null' "$f" >/dev/null || ok=1
done

if [ $ok -ne 0 ]; then
  echo "Metadata validation failed."
  exit 1
else
  echo "All metadata OK."
fi
