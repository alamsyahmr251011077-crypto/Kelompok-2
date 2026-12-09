#!/usr/bin/env bash
set -euo pipefail

IMG="${1:-${IMAGES_DIR:-$HOME/buildroot/output/images}}"

for f in bzImage rootfs.ext2; do
  [ -f "$IMG/$f" ] || { echo "ERROR: $IMG/$f tidak ada. Build dulu atau beri path images." >&2; exit 1; }
done
command -v qemu-system-x86_64 >/dev/null || { echo "ERROR: pasang dulu: sudo apt install qemu-system-x86" >&2; exit 1; }

ACCEL="-cpu qemu64"
[ -w /dev/kvm ] && ACCEL="-enable-kvm -cpu host"

echo ">> Keluar dari QEMU: tekan Ctrl-A lalu X"
exec qemu-system-x86_64 -M pc $ACCEL -m 512M -smp 2 \
  -kernel "$IMG/bzImage" \
  -drive file="$IMG/rootfs.ext2",if=virtio,format=raw \
  -append "rootwait root=/dev/vda console=ttyS0" \
  -nographic \
  -netdev user,id=n0,hostfwd=tcp::1883-:1883 \
  -device virtio-net-pci,netdev=n0
