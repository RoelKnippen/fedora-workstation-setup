#!/usr/bin/env bash

#========================================================
# KNICT - Fedora Workstation
#========================================================
# Description: Automated Fedora workstation configuration
# Platform: Fedora Workstation 45 (ARM64)
# Project: KNICT - Open Source Thoughts
#=========================================================

set -euo pipefail

echo "KNICT Fedrora Workstation Setup"
echo "Starting workstation configuration..."

#---------------------------------------------------------
# Validate operating system
#---------------------------------------------------------

source /etc/os-release

if [[ "$ID" != "fedora" ]]; then
    echo "ERROR: This script only supports Fedora Linux"
    exit 1
fi

echo "Operating system verified: $PRETTY_NAME"

#---------------------------------------------------------
# Check required package manager
#---------------------------------------------------------

if ! command -v dnf >/dev/null 2>&1; then
    echo "ERROR: DNF package manager is not available."
    exit 1
fi

echo "DNF package manager verified."

#----------------------------------------------------------
# Check Flatpak package manager
#----------------------------------------------------------

if ! command -v flatpak >/dev/null 2>&1; then
    echo "ERROR: Flatpak package manager is nog available"
    exit 1
fi

echo "Flatpak package manager verified"

#-----------------------------------------------------------
# Update Fedora RPM packages
#-----------------------------------------------------------

sudo -v

echo "Checking and installing Fedora system updates..."

sudo dnf upgrade --refresh -y

echo "Fedora system update completed."

#------------------------------------------------------------
# Installing required RPM packages
#   - Git
#   - Python 3
#   - Python 3 pip
#   - Libre Office
#------------------------------------------------------------

echo "Ensuring required RPM packages are installed..."

sudo dnf install -y \
    git \
    python3 \
    python3-pip \
    libreoffice-writer

echo "Required RPM packages verified."

#-------------------------------------------------------------
# Ensure flafhub repository is availble
#-------------------------------------------------------------

echo "Checking flathub repository..."

if ! flatpak remotes --columns=name | grep -Fxq "flathub"; then
    echo "Adding flathub repository..."

    sudo flatpak remote-add --system --if-not-exists flathub \
        https://flathub.org/repo/flathub.flatpakrepo

fi

echo "Flathub repository verified"

#--------------------------------------------------------------
# Install Visual Studio Code
#--------------------------------------------------------------

echo "Ensuring Visual Studio Code is installed..."

sudo flatpak install --system -y flathub com.visualstudio.code

echo "Visual Studio Code installation verified."


