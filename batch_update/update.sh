#!/bin/bash

sudo apt update
sudo apt list --upgradeable

BATCH_SIZE=10
PACKAGE_LIST="upgrade_list.txt"

if [ ! -f "$PACKAGE_LIST" ]; then
	echo "Error: Package list not found at $PACKAGE_LIST"
	exit 1
fi

echo "Upgrade List Created"
echo "Starting batched package update: (batch size = $BATCH_SIZE)..."

cat "$PACKAGE_LIST" | xargs -n "$BATCH_SIZE" bash -c '
	for pkg in "$@"; do
		echo "--- Updating $pkg ---"
		# Adjust command based on your distribution (apt, yum, dnf)
		sudo apt install --only-upgrade -y "$pkg"
		# Optional: Clean package cache after each update
		sudo apt clean
	done
'_
echo "All packages processed."
