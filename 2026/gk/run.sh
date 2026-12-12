#!/bin/sh
# run all AoC 2026 gk solutions; export GK=/path/to/gk if not on PATH
# (on a script error gk opens its debug subconsole -- intentional, debug right there)
BIN="${GK:-$(command -v gk || true)}"
[ -n "$BIN" ] || { echo "gk not found: export GK=/path/to/gk (or: GK=/path/to/gk $0)" >&2; exit 1; }
cd "$(dirname "$0")"
for f in [0-9][0-9].k; do
  [ -f "$f" ] || continue
  d=${f%.k}
  echo "== day $d =="
  "$BIN" -q $d.k
done
