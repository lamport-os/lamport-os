#!/bin/bash
# Builds the LAMPORT OS ISO. Run on Debian 13 (or Debian in WSL2) as root:
#   sudo ./build.sh
set -euo pipefail
cd "$(dirname "$(readlink -f "$0")")"

if [ "$(id -u)" -ne 0 ]; then
  echo "Run as root: sudo ./build.sh" >&2
  exit 1
fi

echo "==> Installing build tools"
apt-get update
apt-get install -y live-build debootstrap squashfs-tools xorriso \
  grub-efi-amd64-bin grub-pc-bin mtools dosfstools syslinux isolinux

echo "==> Normalising line endings and permissions (files may come from Windows)"
find auto config -type f -exec sed -i 's/\r$//' {} +
chmod +x auto/* config/hooks/live/*.hook.chroot \
  config/includes.chroot/usr/local/bin/*

echo "==> Configuring"
lb clean
lb config

echo "==> Building (this takes 20-60 minutes)"
lb build

mkdir -p out
mv -f lamport-os-amd64.hybrid.iso out/lamport-os-1.0-amd64.iso
( cd out && sha256sum lamport-os-1.0-amd64.iso > lamport-os-1.0-amd64.iso.sha256 )

echo
echo "Done: $(pwd)/out/lamport-os-1.0-amd64.iso"
