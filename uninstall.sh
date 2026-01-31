#!/bin/bash
set -e

INSTALL_DIR="${HOME}/.local/share/opencode-cli"
BIN_LINK="${HOME}/.local/bin/opencode"
IMAGE_NAME="opencode-cli"

echo "Uninstalling OpenCode CLI wrapper..."

# Remove symlink
if [ -L "${BIN_LINK}" ]; then
    echo "Removing symlink ${BIN_LINK}..."
    rm "${BIN_LINK}"
fi

# Remove install directory
if [ -d "${INSTALL_DIR}" ]; then
    echo "Removing install directory ${INSTALL_DIR}..."
    rm -rf "${INSTALL_DIR}"
fi

# Remove container image
if podman image exists "${IMAGE_NAME}"; then
    echo "Removing container image ${IMAGE_NAME}..."
    podman image rm "${IMAGE_NAME}"
fi

echo "Uninstallation complete!"
echo "Note: User data in XDG directories was preserved."
echo "      Data: ${XDG_DATA_HOME:-$HOME/.local/share}/opencode"
echo "      Cache: ${XDG_CACHE_HOME:-$HOME/.cache}/opencode"
echo "      Config: ${XDG_CONFIG_HOME:-$HOME/.config}/opencode"
