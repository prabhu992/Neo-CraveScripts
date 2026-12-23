#!/bin/bash
set -e

# Dedicated top-level directory for WitAqua
mkdir -p ~/witaqua
cd ~/witaqua

rm -rf .repo/local_manifests/

# Initialize WitAqua 17.0 manifest
repo init -u https://github.com/WitAqua/manifest.git -b 17.0 --git-lfs --depth=1
echo "=================="
echo "Repo init success"
echo "=================="

# Clone your local_manifests repository (lineage-17 branch)
git clone -b lineage-17 https://github.com/prabhu992/local_manifests.git .repo/local_manifests
echo "============================"
echo "Local manifest clone success"
echo "============================"

# Sync without -j flags (ServerHive auto-scales CPU threads)
repo sync --force-sync --no-clone-bundle --no-tags

# Pull Git LFS binaries to avoid smudge/corrupt prebuilt errors
repo forall -c 'git lfs pull'

# Export
export BUILD_USERNAME=prabhu
export BUILD_HOSTNAME=serverhive
export TZ="Asia/Kolkata"
echo "======= Export Done ======"

# Set up build environment (run in a fresh shell/Byobu window)
source build/envsetup.sh
echo "====== Envsetup Done ======="

# Set up device target
breakfast stone
echo "============="

# Fast clean (recommended in ServerHive guide)
mka installclean

# Build ROM (use mka/brunch, no -j flag)
mka bacon
