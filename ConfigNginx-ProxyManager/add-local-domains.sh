#!/bin/bash

# =============== CONFIGURATION ===============
DOMAINS=("wp.local" "blog.local" "store.local") # Add more domains here
HOSTS_FILE="/etc/hosts"
BACKUP_FILE="/etc/hosts.bak"
TAG="# Local Dev Sites"
# ============================================

echo "Backing up $HOSTS_FILE to $BACKUP_FILE..."
sudo cp "$HOSTS_FILE" "$BACKUP_FILE"

# Check if the tag exists
if ! grep -q "$TAG" "$HOSTS_FILE"; then
  echo "Adding section tag to hosts file..."
  echo -e "\n$TAG" | sudo tee -a "$HOSTS_FILE" > /dev/null
fi

for DOMAIN in "${DOMAINS[@]}"; do
  if grep -q "$DOMAIN" "$HOSTS_FILE"; then
    echo "$DOMAIN already exists in $HOSTS_FILE, skipping..."
  else
    echo "Adding $DOMAIN..."
    echo "127.0.0.1 $DOMAIN" | sudo tee -a "$HOSTS_FILE" > /dev/null
  fi
done

echo "✅ Done! Your local domains are now mapped."
