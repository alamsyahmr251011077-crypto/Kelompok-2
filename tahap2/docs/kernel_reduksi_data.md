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
- bzImage baseline (tanpa fragmen): (isi) byte
- bzImage setelah reduksi: (isi) byte
- Selisih: (isi) byte

## Opsi yang ternyata harus dikembalikan karena sistem gagal boot
(isi jika ada)
