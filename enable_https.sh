#!/bin/bash
export PATH=/opt/homebrew/bin:$PATH
LOG=~/projects/hatid/hatid-site/https_watch.log
echo "$(date) watcher started" > "$LOG"
for i in $(seq 1 40); do
  state=$(gh api repos/hatidai/hatid-site/pages --jq '.https_certificate.state // "none"' 2>/dev/null)
  echo "$(date) attempt $i state=$state" >> "$LOG"
  if [ "$state" = "approved" ]; then
    gh api -X PUT repos/hatidai/hatid-site/pages -F https_enforced=true >> "$LOG" 2>&1 && echo "$(date) ENFORCED HTTPS" >> "$LOG"
    exit 0
  fi
  sleep 120
done
echo "$(date) timeout, last state=$state" >> "$LOG"
