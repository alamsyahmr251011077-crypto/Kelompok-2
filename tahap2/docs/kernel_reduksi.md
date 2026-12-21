# Verifikasi Kernel dan systemd setelah Reduksi (O4)

## Opsi kernel yang dibutuhkan systemd dan statusnya
Memeriksa: /home/raihan/buildroot/output/build/linux-6.18.7/.config
OK      CONFIG_DEVTMPFS
OK      CONFIG_CGROUPS
OK      CONFIG_INOTIFY_USER
OK      CONFIG_SIGNALFD
OK      CONFIG_TIMERFD
OK      CONFIG_EPOLL
OK      CONFIG_FHANDLE
OK      CONFIG_NET
OK      CONFIG_UNIX
OK      CONFIG_SYSFS
OK      CONFIG_PROC_FS
OK      CONFIG_TMPFS
OK      CONFIG_TMPFS_POSIX_ACL
OK      CONFIG_TMPFS_XATTR
OK      CONFIG_AUTOFS_FS
OK      CONFIG_VIRTIO_BLK
OK      CONFIG_VIRTIO_NET
OK      CONFIG_EXT4_FS
OK      CONFIG_SERIAL_8250_CONSOLE
Total MISSING: 0

## Uji runtime
- systemctl is-system-running: running
- systemctl --failed: 0 loaded units listed.
- IP eth0: 10.0.2.15

## Kesimpulan

