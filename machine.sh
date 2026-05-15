#!/usr/bin/env bash

CONFIG="$(dirname "$0")/services.conf"
LOGFILE="$(dirname "$0")/logs/checkmyservices.log"
TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

mkdir -p "$(dirname "$LOGFILE")"
touch "$LOGFILE"

MAX_LINES=500

if [[ $(wc -l < "$LOGFILE" 2>/dev/null) -gt $MAX_LINES ]]; then
  tail -n $MAX_LINES "$LOGFILE" > "$LOGFILE.tmp" && mv "$LOGFILE.tmp" "$LOGFILE"
fi

if [[ ! -f "$CONFIG" ]]; then
  echo "Error: config not found → $CONFIG"
  exit 1
fi

echo "  --------------------------------"
echo "  #         Service       Status "
echo "  --------------------------------"

while IFS= read -r line; do
  [[ -z "$line" ]] && continue
  [[ "$line" =~ ^# ]] && continue

  service="$line"

  systemctl status "$service" &>/dev/null
  EXIT_CODE=$?

  if [[ $EXIT_CODE -eq 4 ]]; then
    printf "  Service: %-12s %s\n" "$service" " unknown"
    echo "[$TIMESTAMP] $service — unknown" >> "$LOGFILE"
  elif [[ $EXIT_CODE -eq 3 ]]; then
    printf "  Service:  %-12s %s\n" "$service" " inactive"
    echo "[$TIMESTAMP] $service — inactive" >> "$LOGFILE"
  elif [[ $EXIT_CODE -eq 0 ]]; then
    printf "  Service:  %-12s %s\n" "$service" " active"
    echo "[$TIMESTAMP] $service — active" >> "$LOGFILE"
  fi

done < "$CONFIG"
