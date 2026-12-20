#!/bin/bash
export PATH=/opt/homebrew/bin:$PATH
LOG=~/projects/hatid/hatid-site/https_watch.log
for i in $(seq 1 576); do
  state=$(gh api repos/hatidai/hatid-site/pages --jq ".https_certificate.state // \"none\"" 2>/dev/null)
  echo "$(date) w2 attempt $i state=$state" >> "$LOG"
  if [ "$state" = "approved" ]; then
    gh api -X PUT repos/hatidai/hatid-site/pages -F https_enforced=true >> "$LOG" 2>&1 && echo "$(date) ENFORCED HTTPS" >> "$LOG"
    break
  fi
  sleep 300
done
echo "$(date) w2 end, last state=$state" >> "$LOG"
