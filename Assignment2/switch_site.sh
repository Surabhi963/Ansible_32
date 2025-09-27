#!/bin/bash

# Path to the Nginx virtual host configuration
CONF=/etc/nginx/sites-available/team.conf

# List of members to cycle through
MEMBERS=("pooja" "shreyas" "chirag")

# Extract the current website from the config
current=$(grep -oP '/var/www/\K[a-z]+' "$CONF")

# Find the next member in the cycle
for i in "${!MEMBERS[@]}"; do
    if [ "${MEMBERS[$i]}" = "$current" ]; then
        # Calculate next index (wrap around)
        next_index=$(( (i + 1) % ${#MEMBERS[@]} ))
        next_member=${MEMBERS[$next_index]}
        break
    fi
done

# Replace current website with next website in Nginx config
sed -i "s|/var/www/$current|/var/www/$next_member|" "$CONF"

# Reload Nginx to apply changes
nginx -s reload

