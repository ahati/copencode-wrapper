#!/bin/bash
set -e

INSTALL_DIR="${HOME}/.local/share/opencode-cli"
BIN_LINK="${HOME}/.local/bin/opencode"
IMAGE_NAME="opencode-cli"

echo "Uninstalling OpenCode CLI wrapper..."

# Remove symlinks
echo "Cleaning up symlinks..."
rm -f "${BIN_LINK}"
rm -f "${HOME}/.local/bin/opencode-update"

# Detection logic for Podman/Docker
if command -v podman >/dev/null 2>&1; then
    ENGINE="podman"
elif command -v docker >/dev/null 2>&1; then
    ENGINE="docker"
else
    echo "Warning: No container engine found. Skipping image cleanup."
fi

# Remove install directory
if [ -d "${INSTALL_DIR}" ]; then
    echo "Removing install directory ${INSTALL_DIR}..."
    rm -rf "${INSTALL_DIR}"
fi

# Remove all opencode-cli images (latest and versioned)
if [ -n "${ENGINE}" ]; then
    IMAGES=$(${ENGINE} images --format "{{.Repository}}:{{.Tag}}" | grep "opencode-cli" || true)
    if [ -n "${IMAGES}" ]; then
        echo "Removing container images..."
        echo "${IMAGES}" | xargs ${ENGINE} image rm
    fi
fi



echo "Uninstallation complete!"
echo "Note: User data in XDG directories was preserved."
echo "      Data: ${XDG_DATA_HOME:-$HOME/.local/share}/opencode"
echo "      Cache: ${XDG_CACHE_HOME:-$HOME/.cache}/opencode"
echo "      Config: ${XDG_CONFIG_HOME:-$HOME/.config}/opencode"
