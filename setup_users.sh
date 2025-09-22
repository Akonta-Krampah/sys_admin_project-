#!/bin/bash
# Author: Michael Krampah
# Project: Linux Multi-Team Access Management
# Purpose: Create users, groups, and directories with base permissions

# Create groups
for grp in devs qa ops managers; do
    sudo groupadd $grp
done

# Create users and assign them to groups
sudo useradd -m -aG devs Mike
sudo useradd -m -aG qa Solomon
sudo useradd -m -aG ops Albert
sudo useradd -m -aG managers Comfort

# Create application directories
sudo mkdir -p /srv/app/{code,logs,reports}

# Assign group ownership
sudo chown -R root:devs /srv/app/code
sudo chown -R root:qa /srv/app/logs
sudo chown -R root:managers /srv/app/reports

# Set base permissions
sudo chmod 770 /srv/app/code       # devs full access
sudo chmod 750 /srv/app/logs       # qa read-only
sudo chmod 750 /srv/app/reports    # managers read-only

echo "Users, groups, and base directories created successfully."

