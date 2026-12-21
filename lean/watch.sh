#!/usr/bin/env bash
# Watch lean/ and notes/ and re-run ./check.sh whenever a .lean or .tex
# file changes.  Everything is appended to .check.log.
#   ./lean/watch.sh        (Ctrl-C to stop; leave it running in a terminal)
set -u
cd "$(dirname "$0")/.."
LOG=.check.log

signature() {
  find lean notes -type f \( -name '*.lean' -o -name '*.tex' \) -printf '%p %T@\n' 2>/dev/null \
    | sort | sha1sum
}

run_check() {
  local when
  when=$(date '+%H:%M:%S')
  echo "[$when] change detected -- checking ..."
  if ./check.sh >> "$LOG" 2>&1; then
    echo "[$when] OK" | tee -a "$LOG"
  else
    echo "[$when] FAILED -- see $LOG" | tee -a "$LOG"
  fi
}

echo "watching lean/ and notes/  (Ctrl-C to stop)"
last=$(signature)
run_check
while true; do
  sleep 2
  cur=$(signature)
  if [ "$cur" != "$last" ]; then
    sleep 1                       # let the editor finish writing
    last=$(signature)
    run_check
  fi
done
