#!/bin/bash

# Nextcloud App Signing Script
# This script is intended to be run inside the Nextcloud environment (VM)
# where the 'occ' command is available.

APP_PATH=${1:-"/var/www/html/custom_apps/hello_world"}
NEXTCLOUD_PATH=${2:-"/var/www/html"}
KEY_PATH=${3:-"/home/lima/hello_world.key"}
CRT_PATH=${4:-"/home/lima/hello_world.crt"}

if [ ! -f "$NEXTCLOUD_PATH/occ" ]; then
    echo "Error: occ not found at $NEXTCLOUD_PATH/occ"
    exit 1
fi

echo "Signing app at $APP_PATH..."

sudo -u www-data php "$NEXTCLOUD_PATH/occ" integrity:sign-app \
    --privateKey="$KEY_PATH" \
    --certificate="$CRT_PATH" \
    --path="$APP_PATH"

echo "Signing complete. Check $APP_PATH/appinfo/signature.json"
