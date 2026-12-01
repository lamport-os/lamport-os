#!/bin/bash
# Downloads the upstream source code for the third-party parts of LAMPORT OS
# into ./upstream-src. Run on Debian (or WSL Debian). Needs ~3 GB free.
set -euo pipefail
cd "$(dirname "$(readlink -f "$0")")"
mkdir -p upstream-src
cd upstream-src

echo "==> Solana CLI (Anza Agave, Apache-2.0)"
if [ ! -d agave ]; then
  git clone --depth 1 https://github.com/anza-xyz/agave.git
fi

echo "==> Chromium as packaged by Debian (BSD-3-Clause + others, ~1.5 GB)"
if ! apt-get source --download-only chromium; then
  cat <<'EOF'
apt-get source failed. Enable source packages first, then rerun:
  sudo sed -i 's/^Types: deb$/Types: deb deb-src/' /etc/apt/sources.list.d/debian.sources
  sudo apt-get update
EOF
  exit 1
fi

echo
echo "Sources are in $(pwd)."
echo "Phantom is closed source, so its code is not available to download."
