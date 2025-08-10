#!/usr/bin/env bash
set -euo pipefail

if [ $# -lt 2 ]; then
  echo "Usage: ./scripts/new_case.sh "Title here" slug-here" >&2
  exit 1
fi

TITLE="$1"
SLUG="$2"

# Find next ID
next_id=$(printf "%04d" $(find cases -maxdepth 1 -type d -name '[0-9][0-9][0-9][0-9]-*' 2>/dev/null | wc -l | awk '{print $1 + 1}'))
case_dir="cases/${next_id}-${SLUG}"

mkdir -p "${case_dir}"/{repro,logs,patch,screenshots}

cat > "${case_dir}/README.md" <<EOF
# ${TITLE}

**Summary.** One or two sentences explaining the bug and the impact.

## Root cause
Short, technical explanation of the underlying cause.

## Fix
How the change addresses it. Mention scope and risk.

## Reproduction
See \`repro/steps.md\`.

## Upstream
- Issue: <link>
- PR: <link>
EOF

cat > "${case_dir}/status.json" <<EOF
{
  "upstream_issue": "",
  "upstream_pr": "",
  "project": "",
  "tags": ["bugfix"],
  "state": "proposed",
  "dates": {
    "discovered": "",
    "fixed": "",
    "merged": ""
  }
}
EOF

cat > "${case_dir}/repro/steps.md" <<'EOF'
# Reproduction steps

1. Describe environment and prerequisites.
2. Steps to reproduce.
3. Expected vs actual result.
EOF

touch "${case_dir}/logs/before.txt" "${case_dir}/logs/after.txt"
echo "Case scaffold created at: ${case_dir}"
