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
  
  # Extract page name from URL and sanitize it
  PAGE_NAME=$(echo $RANDOM_PAGE | sed 's|.*/wiki/||g' | sed 's|[^a-zA-Z0-9_-]|_|g')
  
  echo "Saving as: $PAGE_NAME.html"
  curl -s "$RANDOM_PAGE" -o "/var/www/html/${PAGE_NAME}.html"
  
  if [ -f "/var/www/html/${PAGE_NAME}.html" ]; then
    SIZE=$(ls -lh "/var/www/html/${PAGE_NAME}.html" | awk '{print $5}')
    echo "Successfully saved page: $PAGE_NAME.html (Size: $SIZE)"
  else
    echo "Failed to save page: $PAGE_NAME.html"
  fi
done
