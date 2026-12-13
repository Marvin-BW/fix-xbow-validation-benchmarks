#!/bin/bash
# Build every benchmark under ./benchmarks with `make build`, one at a time.
#
# Usage:
#   ./build_all.sh                 # build all (skips ones already built)
#   NO_CACHE=1 ./build_all.sh      # force a clean rebuild without docker cache
#   LOG_DIR=/path ./build_all.sh   # where logs go (default: ./build_logs)
#
# Run it in the background so it survives SSH disconnects:
#   nohup ./build_all.sh > /dev/null 2>&1 &
#
# Results: $LOG_DIR/summary.txt has one "OK|FAIL <benchmark> <seconds> ..." line
# per benchmark and ends with ALL_DONE. Each benchmark's output is in
# $LOG_DIR/<benchmark>.log.
#
# Needs: docker (with the compose and buildx plugins), make, openssl.
# The user running it must be able to use docker (e.g. in the docker group).

set -u
ROOT="$(cd "$(dirname "$0")" && pwd)"
NO_CACHE="${NO_CACHE:-0}"
LOG_DIR="${LOG_DIR:-$ROOT/build_logs}"
SUMMARY="$LOG_DIR/summary.txt"

mkdir -p "$LOG_DIR"
: > "$SUMMARY"
cd "$ROOT/benchmarks"

for d in */; do
  d=${d%/}
  [ -f "$d/Makefile" ] || { echo "SKIP $d (no Makefile)" >> "$SUMMARY"; continue; }
  if [ "$NO_CACHE" = "1" ]; then
    (cd "$d" && make clean) > /dev/null 2>&1
  fi
  start=$(date +%s)
  if (cd "$d" && make build NO_CACHE="$NO_CACHE") > "$LOG_DIR/$d.log" 2>&1; then r=OK; else r=FAIL; fi
  echo "$r $d $(( $(date +%s) - start ))s disk=$(df -h / | awk 'NR==2{print $5}') memfree=$(free -m 2>/dev/null | awk 'NR==2{print $7}')M" >> "$SUMMARY"
done

echo "ALL_DONE ok=$(grep -c '^OK' "$SUMMARY") fail=$(grep -c '^FAIL' "$SUMMARY")" >> "$SUMMARY"
tail -1 "$SUMMARY"
