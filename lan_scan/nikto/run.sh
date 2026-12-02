#!/bin/sh
# Non-destructive nikto sweep. Targets come from a git-ignored file, one per line:
#   <host> <port> <-ssl|-nossl>
# Example: 10.0.0.10 8080 -nossl
TARGETS="${TARGETS:-/out/nikto/targets.local.txt}"
grep -v '^\s*#' "$TARGETS" | while read -r host port ssl; do
  [ -z "$host" ] && continue
  echo "=== $host:$port $(date -u +%H:%M:%S)"
  nikto -h "$host" -p "$port" $ssl -Tuning 123b -maxtime 15m -timeout 10 -nointeractive -ask no -o "/out/nikto/04_nikto_${host}_${port}.txt" -Format txt 2>&1 | tail -4
done
echo DONE
