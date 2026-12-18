#!/usr/bin/env bash
# Cek opsi kernel yang dibutuhkan systemd.
# Pakai: ./check_kernel_opts.sh [path-ke-.config-kernel]
CFG="${1:-$(ls -d $HOME/buildroot/output/build/linux-[0-9]*/.config 2>/dev/null | head -1)}"
[ -f "$CFG" ] || { echo "ERROR: file .config kernel tidak ditemukan. Beri path sebagai argumen." >&2; exit 2; }
echo "Memeriksa: $CFG"
MISS=0
for o in DEVTMPFS CGROUPS INOTIFY_USER SIGNALFD TIMERFD EPOLL FHANDLE NET UNIX \
         SYSFS PROC_FS TMPFS TMPFS_POSIX_ACL TMPFS_XATTR AUTOFS_FS \
         VIRTIO_BLK VIRTIO_NET EXT4_FS SERIAL_8250_CONSOLE; do
  if grep -q "^CONFIG_$o=[ym]" "$CFG"; then echo "OK      CONFIG_$o"
  else echo "MISSING CONFIG_$o"; MISS=$((MISS+1)); fi
done
echo "Total MISSING: $MISS"
exit $MISS
