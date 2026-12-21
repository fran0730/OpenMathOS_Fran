#!/usr/bin/env bash
# Re-run ./check.sh whenever a source file changes.
#   ./tools/watch.sh        (Ctrl-C to stop; log in .check.log)
set -u
cd "$(dirname "$0")/.."
LOG=.check.log

signature() {
  find . -path ./.git -prune -o -type f \( -name '*.lean' -o -name '*.tex' \
    -o -name '*.md' -o -name '*.sh' -o -name '*.py' -o -name '.gitignore' \) \
    -printf '%p %T@\n' 2>/dev/null | sort | sha1sum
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

echo "watching the repository (Ctrl-C to stop)"
last=$(signature)
run_check
while true; do
  sleep 2
  cur=$(signature)
  if [ "$cur" != "$last" ]; then
    sleep 1
    last=$(signature)
    run_check
  fi
done
