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
Reduksi kernel (O4) pada linux-6.18.7 berhasil dilakukan tanpa menghilangkan opsi wajib systemd (Total MISSING: 0) dan sistem tetap berjalan stabil saat runtime (running, 0 unit gagal, serta jaringan aktif dengan IP 10.0.2.15).

Opsi yang dipertahankan dan alasannya:

DEVTMPFS, CGROUPS, SYSFS, PROC_FS, TMPFS, TMPFS_POSIX_ACL, TMPFS_XATTR, AUTOFS_FS, EXT4_FS: diperlukan untuk sistem berkas virtual, manajemen cgroup, atribut izin, dan mounting rootfs oleh systemd.

INOTIFY_USER, SIGNALFD, TIMERFD, EPOLL, FHANDLE, NET, UNIX: diperlukan untuk event loop, komunikasi antarproses/unit, dan soket lokal systemd.

VIRTIO_BLK, VIRTIO_NET, SERIAL_8250_CONSOLE: diperlukan agar disk virtual, antarmuka jaringan QEMU, dan konsol serial ttyS0 tetap berfungsi.

Masalah yang ditemukan dan solusinya:

Pada verifikasi kernel pasca-reduksi, tidak ada opsi systemd yang hilang (Total MISSING: 0) dan tidak ada unit yang gagal saat runtime. (Jika ingin menyebut masalah jaringan sebelumnya di sisi overlay: antarmuka guest bernama ens3 sehingga sempat tidak mendapat IP karena aturan bawaan hanya mencocokkan eth0; solusinya menambahkan 20-wired.network dengan Name=e* dan mengaktifkan systemd-networkd.)
