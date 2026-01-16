#!/bin/bash

# Create paths
mkdir -p /usr/share/nix-store
mkdir -p /var/lib/nix-store
mkdir -p /var/cache/nix-store
mkdir -p /nix

# Module
echo overlay > /etc/modules-load.d/overlay.conf

# Create systemd service
cat << 'EOF' > /etc/systemd/system/nix-overlay.service
[Unit]
Description=Mount OverlayFS for /nix
DefaultDependencies=no
After=local-fs.target
Before=nix-daemon.service

[Service]
Type=oneshot
ExecStart=/usr/bin/mount-nix-overlay.sh
RemainAfterExit=yes
ConditionPathExists=/usr/bin/mount-nix-overlay.sh

[Install]
WantedBy=multi-user.target
EOF
# Allow execution of script
chmod +x /usr/bin/mount-nix-overlay.sh
# Enable service
systemctl enable nix-overlay.service

# Nix install
dfn5 -y install https://nix-community.github.io/nix-installers/nix/x86_64/nix-multi-user-2.24.10.rpm

if [ -d /nix/store ]; then
  mv /nix/* /usr/share/nix-store/
fi