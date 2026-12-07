#!/usr/bin/env bash
# Regression test for slop-scan.sh: the seeded fixtures must hit every
# scriptable signal, and the clean fixtures must hit none.
set -uo pipefail
here=$(cd "$(dirname "$0")" && pwd)
scan="$here/../slop-scan.sh"
expected="C1 C2 C3 C4 C5 C6 C7 C8 C9 C10 C11 C12 V1 V2 V3 V4 V5 V6 V8 V9 V10 V11 V12 L1 L3 L5 T1 T2 M1 M2 M3 M5 M6 A1 A2 D1"
fail=0

if ! command -v rg >/dev/null 2>&1; then
  echo "slop-scan tests: FAIL: ripgrep (rg) is not on PATH, and slop-scan needs it for every check."
  exit 1
fi

out=$("$scan" "$here/slop.tsx" "$here/slop.css")
for id in $expected; do
  if ! grep -q "^== $id " <<<"$out"; then echo "MISS: $id not reported on the slop fixtures"; fail=1; fi
done
grep -A40 'ripgrep failed' <<<"$out"

out=$("$scan" "$here/clean.tsx" "$here/clean.css")
if grep -q '^== ' <<<"$out"; then
  echo "FALSE POSITIVE on the clean fixtures:"; grep -A3 '^== ' <<<"$out"; fail=1
fi

[ "$fail" -eq 0 ] && echo "slop-scan tests: pass" || echo "slop-scan tests: FAIL"
exit "$fail"
