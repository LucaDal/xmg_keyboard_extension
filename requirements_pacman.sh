#!/usr/bin/bash
set -e

# Install system dependencies for Arch Linux and EndeavourOS
sudo pacman -S --needed $PACMAN_EXTRA_ARGS \
    python \
    python-pip \
    base-devel \
    cairo \
    gobject-introspection \
    pkgconf \
    gtk3 \
    libappindicator \
    libusb \
    xdg-utils
