#!/usr/bin/env bash
# Find likely hard-coded secrets before they reach Git.
set -euo pipefail

target=${1:-.}
[[ -e $target ]] || { echo "No such path: $target" >&2; exit 2; }

patterns=(
  'AKIA[0-9A-Z]{16}'
  'gh[pousr]_[A-Za-z0-9]{36,}'
  '-----BEGIN ([A-Z]+ )?PRIVATE KEY-----'
  '(password|passwd|secret|api_?key|token)[[:space:]]*[:=][[:space:]]*["'\''][^"'\'' $]{6,}["'\'']'
)
args=()
for p in "${patterns[@]}"; do args+=(-e "$p"); done

rc=0
hits=$(grep -rniIE --exclude-dir=.git --exclude-dir=node_modules "${args[@]}" -- "$target") || rc=$?
case $rc in
  0) echo "Possible secrets (values hidden):"
     # print only file and line number so the secret is not copied into CI logs
     awk -F: '{print "  " $1 ":" $2}' <<< "$hits"
     exit 1 ;;
  1) echo "No secrets found." ;;
  *) echo "Scan failed." >&2; exit 2 ;;
esac
