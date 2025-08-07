#!/bin/bash

# =============== CONFIGURATION ===============
DOMAINS=("wp.local" "blog.local" "store.local") # Match these with what you added
HOSTS_FILE="/etc/hosts"
BACKUP_FILE="/etc/hosts.bak"
TAG="# Local Dev Sites"
# ============================================

echo "Backing up $HOSTS_FILE to $BACKUP_FILE..."
sudo cp "$HOSTS_FILE" "$BACKUP_FILE"

echo "Removing local dev domain entries..."

# Use a temporary file to hold cleaned content
TEMP_FILE=$(mktemp)

# Copy everything except the custom domains and the tag
sudo awk -v tag="$TAG" -v domains="${DOMAINS[*]}" '
BEGIN {
  split(domains, dlist);
  for (i in dlist) {
    domainMap[dlist[i]] = 1;
  }
}
{
  skip = 0;
  for (d in domainMap) {
    if ($0 ~ d) {
      skip = 1;
    }
  }
  if (index($0, tag)) skip = 1;

  if (!skip) print $0;
}' "$HOSTS_FILE" > "$TEMP_FILE"

# Replace the original hosts file with the cleaned one
sudo cp "$TEMP_FILE" "$HOSTS_FILE"
rm "$TEMP_FILE"

echo "✅ Done! The specified domains and tag have been removed from your hosts file."
