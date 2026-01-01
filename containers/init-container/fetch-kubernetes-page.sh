#!/bin/sh
set -e

echo "Fetching Kubernetes Wikipedia page..."
curl -s "https://en.wikipedia.org/wiki/Kubernetes" -o /var/www/html/kubernetes.html

if [ -f /var/www/html/kubernetes.html ]; then
  echo "Successfully saved Kubernetes page"
  ls -lh /var/www/html/
else
  echo "Failed to save page"
  exit 1
fi
