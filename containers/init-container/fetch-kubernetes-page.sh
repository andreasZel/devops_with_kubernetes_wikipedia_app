#!/bin/sh
set -e

echo "Fetching Kubernetes Wikipedia page..."
curl -s "https://en.wikipedia.org/wiki/Kubernetes" -o /var/www/html/index.html

if [ -f /var/www/html/index.html ]; then
  echo "Successfully saved Kubernetes page as index.html"
  ls -lh /var/www/html/
else
  echo "Failed to save page"
  exit 1
fi
