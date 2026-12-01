# Builds LAMPORT OS from Windows using WSL2 with Debian.
# One-time setup (as Administrator, then restart):  wsl --install -d Debian
# Then run from this folder:                          .\build-windows.ps1
$ErrorActionPreference = 'Stop'
$distro = 'Debian'

$src = $PSScriptRoot
$wslSrc = (wsl.exe -d $distro -- wslpath -a "$src").Trim()

# Build inside the Linux filesystem: building on /mnt/c is slow and breaks permissions.
wsl.exe -d $distro -u root -- bash -c "rm -rf /root/lamport-os && cp -r '$wslSrc' /root/lamport-os && cd /root/lamport-os && sed -i 's/\r$//' build.sh && bash build.sh"
if ($LASTEXITCODE -ne 0) { throw "Build failed. See /root/lamport-os/build.log inside WSL." }

New-Item -ItemType Directory -Force (Join-Path $src 'out') | Out-Null
wsl.exe -d $distro -u root -- bash -c "cp /root/lamport-os/out/* '$wslSrc/out/'"
Write-Host "ISO copied to $(Join-Path $src 'out')"
