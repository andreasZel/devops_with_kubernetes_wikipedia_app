#!/bin/sh
set -e

while true; do
  # Random sleep between 5 and 15 minutes (300-900 seconds)
  SLEEP_TIME=$((RANDOM % 601 + 300))
  MINUTES=$((SLEEP_TIME / 60))
  echo "Sleeping for $SLEEP_TIME seconds (approximately $MINUTES minutes)"
  sleep $SLEEP_TIME
  
  echo "Fetching random Wikipedia page..."
  
  # Get redirect location from Special:Random
  RANDOM_PAGE=$(curl -s "https://en.wikipedia.org/wiki/Special:Random" -L -I 2>/dev/null | grep -i "^location:" | tail -1 | awk '{print $2}' | tr -d '\r' | tr -d '\n')
  
  if [ -z "$RANDOM_PAGE" ]; then
    echo "Failed to get random page URL, retrying..."
    continue
  fi
  
  echo "Got random page: $RANDOM_PAGE"
  
  # Save as index.html to replace the current content
  echo "Saving as: index.html"
  curl -s "$RANDOM_PAGE" -o "/var/www/html/index.html"
  
  if [ -f "/var/www/html/index.html" ]; then
    SIZE=$(ls -lh "/var/www/html/index.html" | awk '{print $5}')
    echo "Successfully saved page: index.html (Size: $SIZE)"
  else
    echo "Failed to save page"
  fi
done
