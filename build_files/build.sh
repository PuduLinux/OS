#!/bin/bash

set -ouex pipefail

# Remove GNOME
dnf remove -y gnome-shell \
              gnome-session \
              gnome-control-center \
              gnome-software

# Enable COPRs
dnf --setopt=keepcache=True install -y --nogpgcheck --repofrompath 'terra,https://repos.fyralabs.com/terra$releasever' terra-release terra-gpg-keys
# dnf5 -y copr enable ublue-os/staging
# dnf5 -y install package
# Disable COPRs so they don't end up enabled on the final image:
# dnf5 -y copr disable ublue-os/staging

# Install packages
dnf install -y umbriel \
               noctalia \
               greetd \
               tuigreet \
               xdg-desktop-portal-umbriel \
               xdg-desktop-portal-gtk \
               kitty \
               fastfetch

dnf clean all

# Copy system_files/ last so it overrides package defaults
cp -avf "/ctx/system_files"/. /

# The F45 base reports ID="fedora-remix", which bootc-image-builder has no repos for
# ("requested repository not found"). ponytail: drop once osbuild/image-builder#2866 lands.
sed -i 's/^ID=.*/ID=fedora/' /usr/lib/os-release

# Enable unit files
systemctl enable greetd

# Configure
mkdir -p /etc/xdg/umbriel
sed 's/^# autostart = .*/autostart = ["noctalia"]/' /usr/share/umbriel/config.toml > /etc/xdg/umbriel/config.toml
grep -q '^autostart = \["noctalia"\]' /etc/xdg/umbriel/config.toml