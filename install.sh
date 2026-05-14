#!/bin/bash

# =============================================================================
# DBOpsKit Offline Installation Script
# =============================================================================

set -e

# Get the directory where the script is located
BASE_DIR="$(pwd)"
PYTHON_PKGS_DIR="${BASE_DIR}/python_packages"
ANSIBLE_COLL_DIR="${BASE_DIR}/ansible_collection"
DEST_COLL_PATH="/Ansible/pkgs/ansible_collections"

echo "Starting offline installation..."

# 1. Install Python Packages
if [ -d "$PYTHON_PKGS_DIR" ]; then
    echo "--- Installing Python packages ---"
    pip install --no-index --find-links="$PYTHON_PKGS_DIR" -r "${PYTHON_PKGS_DIR}/requirements.txt"
else
    echo "Error: Python packages directory not found at $PYTHON_PKGS_DIR"
    exit 1
fi

# 2. Install Ansible Collections
if [ -d "$ANSIBLE_COLL_DIR" ]; then
    echo "--- Installing Ansible collections to $DEST_COLL_PATH ---"
    mkdir -p "$DEST_COLL_PATH"
    
    # Run from the collection directory so it finds the local tarballs
    cd "$ANSIBLE_COLL_DIR"
    ansible-galaxy collection install -r requirements.yml -p "$DEST_COLL_PATH"
    cd "$BASE_DIR"
else
    echo "Error: Ansible collections directory not found at $ANSIBLE_COLL_DIR"
    exit 1
fi

echo ""
echo "============================================================================="
echo "Installation Complete!"
echo "============================================================================="
echo "Verification Commands:"
echo "  1. ansible-galaxy collection list"
echo "  2. pip list | grep -E 'oracledb|psycopg2|ansible-runner'"
echo "============================================================================="
