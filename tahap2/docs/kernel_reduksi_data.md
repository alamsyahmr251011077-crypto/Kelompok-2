# Data reduksi kernel (O3)

| Opsi yang dimatikan | Alasan |
|---|---|
| CONFIG_SOUND | Gateway IoT headless, tidak butuh audio |
| CONFIG_USB_SUPPORT | Target QEMU memakai virtio dan konsol serial, tanpa USB |
| CONFIG_DRM | Tanpa layar grafis (QEMU -nographic) |
| CONFIG_FB | Tanpa framebuffer |
| CONFIG_WLAN | Tanpa nirkabel; jaringan lewat virtio-net |
| CONFIG_BT | Tanpa Bluetooth |
| CONFIG_XEN | Bukan guest Xen |
| CONFIG_BTRFS_FS / CONFIG_XFS_FS | Rootfs memakai ext4 |
| CONFIG_NFS_FS | Tanpa klien NFS |
| CONFIG_INPUT_MOUSE | Tanpa mouse |

## Ukuran kernel (diisi penguji)
- bzImage baseline (tanpa fragmen): 6665216 byte
- bzImage setelah reduksi: 5751808 byte
- Selisih: 943408 byte

## Opsi yang ternyata harus dikembalikan karena sistem gagal boot
Tidak ada. Sistem boot normal dengan seluruh opsi reduksi diterapkan (Linux 6.18.7): systemd berjalan, jaringan DHCP dan layanan mosquitto serta sensor-sim aktif.
