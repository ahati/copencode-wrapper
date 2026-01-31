#!/bin/bash
set -e

INSTALL_DIR="${HOME}/.local/share/opencode-cli"
BIN_DIR="${HOME}/.local/bin"
SOURCE_DIR="$(dirname "$(readlink -f "$0")")"

echo "Installing OpenCode CLI wrapper..."

# Create install directory
mkdir -p "${INSTALL_DIR}"

# Copy files
echo "Copying files to ${INSTALL_DIR}..."
cp "${SOURCE_DIR}/Containerfile" "${INSTALL_DIR}/"
cp "${SOURCE_DIR}/opencode" "${INSTALL_DIR}/"
cp "${SOURCE_DIR}/uninstall.sh" "${INSTALL_DIR}/"
cp "${SOURCE_DIR}/update.sh" "${INSTALL_DIR}/"

# Setup executable
chmod +x "${INSTALL_DIR}/opencode"
chmod +x "${INSTALL_DIR}/uninstall.sh"
chmod +x "${INSTALL_DIR}/update.sh"

# Build the image
echo "Building Docker image..."
bash "${INSTALL_DIR}/update.sh"

# Create symlinks
mkdir -p "${BIN_DIR}"
ln -sf "${INSTALL_DIR}/opencode" "${BIN_DIR}/opencode"
ln -sf "${INSTALL_DIR}/update.sh" "${BIN_DIR}/opencode-update"

echo "Installation complete!"
echo "Ensure '${BIN_DIR}' is in your PATH."
echo "Run 'opencode --version' to get started."
echo "Run 'opencode-update' to update to the latest version."
