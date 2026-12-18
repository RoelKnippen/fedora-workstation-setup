#!/usr/bin/env bash

#========================================================
# KNICT - Fedora Workstation
#========================================================
# Description: Automated Fedora workstation configuration
# Platform: Fedora Workstation 45 (ARM64)
# Project: KNICT - Open Source Thoughts
#=========================================================

set -euo pipefail


# ------------------------------------------------------------
# Command-line options
# ------------------------------------------------------------

RUN_SYSTEM_UPDATE=false

case "${1:-}" in
    "")
        ;;
    --system-update)
        RUN_SYSTEM_UPDATE=true
        ;;
    *)
        echo "Usage: $0 [--system-update]"
        exit 1
        ;;
esac


echo "KNICT Fedora Workstation Setup"
echo "Starting workstation configuration..."


# ------------------------------------------------------------
# Preflight: Validate operating system and architecture
# ------------------------------------------------------------

source /etc/os-release

if [[ "$ID" != "fedora" ]]; then
    echo "ERROR: This script only supports Fedora Linux."
    exit 1
fi

if [[ "$VERSION_ID" != "45" ]]; then
    echo "ERROR: This script was designed for Fedora 45."
    exit 1
fi

ARCHITECTURE="$(uname -m)"

if [[ "$ARCHITECTURE" != "aarch64" ]]; then
    echo "ERROR: This script requires ARM64 (aarch64)."
    exit 1
fi

echo "Operating system verified: $PRETTY_NAME"
echo "Architecture verified: $ARCHITECTURE"

#-----------------------------------------------------------
# Validate administrative privileges
#-----------------------------------------------------------

sudo -v
echo "Administrative privileges verified"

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
    echo "ERROR: Flatpak package manager is not available"
    exit 1
fi

echo "Flatpak package manager verified"

# ---------------------------------------------------------
# Preflight: Verify Fedora repository metadata
# ---------------------------------------------------------

echo "Checking Fedora repository metadata..."

if sudo dnf --setopt=zchunk=False makecache --refresh; then
    echo "Fedora repository metadata verified."
else
    echo "ERROR: Unable to refresh Fedora repositories."
    exit 1
fi

# ------------------------------------------------------------
# Optional Fedora system update
# ------------------------------------------------------------

if [[ "$RUN_SYSTEM_UPDATE" == true ]]; then
    echo "Updating Fedora system packages..."
    sudo dnf --setopt=zchunk=False upgrade --refresh -y
    echo "Fedora system update completed."
else
    echo "Skipping Fedora system updates."
    echo "Use --system-update to explicitly enable updates."
fi


#------------------------------------------------------------
# Installing required RPM packages
#   - Git
#   - Python 3
#   - Python 3 pip
#   - Libre Office
#------------------------------------------------------------

echo "Ensuring required RPM packages are installed..."


sudo dnf --setopt=zchunk=False install -y \
    git \
    python3 \
    python3-pip \
    libreoffice-writer


echo "Required RPM packages verified."

#-------------------------------------------------------------
# Ensure flafhub repository is availble
#-------------------------------------------------------------

echo "Checking flathub repository..."

if ! flatpak remotes --system --columns=name | grep -Fxq "flathub"; then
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


