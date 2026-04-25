#!/bin/bash
set -e

CONFIG_DIR="/workspaces/BonisHome/config"
CUSTOM_COMPONENTS_DIR="${CONFIG_DIR}/custom_components"
HACS_DIR="${CUSTOM_COMPONENTS_DIR}/hacs"

echo "Installing HACS..."

mkdir -p "${HACS_DIR}"

# Download HACS
curl -L -s https://get.hacs.xyz | bash -

echo "HACS installed successfully in ${HACS_DIR}."
echo "Please restart Home Assistant after the container is running."
