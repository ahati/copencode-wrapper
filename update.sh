#!/bin/bash
set -e

IMAGE_NAME="opencode-cli"
INSTALL_DIR="${HOME}/.local/share/opencode-cli"
CONTAINERFILE="${INSTALL_DIR}/Containerfile"

# If not installed, use current directory
if [ ! -f "${CONTAINERFILE}" ]; then
    CONTAINERFILE="$(dirname "$0")/Containerfile"
    SOURCE_DIR="$(dirname "$0")"
else
    SOURCE_DIR="${INSTALL_DIR}"
fi

# Detection logic for Podman/Docker
if command -v podman >/dev/null 2>&1; then
    ENGINE="podman"
elif command -v docker >/dev/null 2>&1; then
    ENGINE="docker"
else
    echo "Error: No container engine (podman or docker) found."
    exit 1
fi

echo "Checking for latest OpenCode version..."
LATEST_VERSION=$(curl -s https://api.github.com/repos/anomalyco/opencode/releases/latest | grep '"tag_name":' | sed -E 's/.*"v([^"]+)".*/\1/')

if [ -z "${LATEST_VERSION}" ]; then
    echo "Error: Could not determine latest version."
    exit 1
fi

VERSION_TAG="${IMAGE_NAME}:${LATEST_VERSION}"

if ${ENGINE} image exists "${VERSION_TAG}" 2>/dev/null || ${ENGINE} image inspect "${VERSION_TAG}" >/dev/null 2>&1; then
    echo "Image ${VERSION_TAG} already exists."
else
    echo "Building ${VERSION_TAG}..."
    ${ENGINE} build -t "${VERSION_TAG}" -f "${CONTAINERFILE}" "${SOURCE_DIR}"
fi

# Update latest tag
echo "Updating ${IMAGE_NAME}:latest to ${LATEST_VERSION}..."
${ENGINE} tag "${VERSION_TAG}" "${IMAGE_NAME}:latest"


echo "Update complete. Current version: ${LATEST_VERSION}"
