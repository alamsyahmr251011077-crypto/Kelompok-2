# Persiapan Buildroot (Tahap 2)

- Versi Buildroot (ditetapkan dosen): (2026.02)
- SHA256 berkas tar.gz: (65528a544f1e07c2f5ec487beca483bd380a6af8351a45f3649a19a0e8b63de2  buildroot-2026.02.3.tar.gz)
- Mesin build: Ubuntu 22,04/24.04, RAM (6000) MB, disk kosong (45) GB
- Lokasi: ~/buildroot (di luar repositori, bukan Shared Folder, bukan root)

## Perintah
sudo apt update
sudo apt install -y build-essential git wget cpio unzip rsync bc libncurses-dev file libssl-dev python3 flex bison libelf-dev gawk qemu-system-x86

cd ~
wget https://buildroot.net/downloads/buildroot-2026.02.3.tar.gz
wget https://buildroot.net/downloads/buildroot-2026.02.3.tar.gz.sign
sha256sum buildroot-2026.02.3.tar.gz
cat buildroot-2026.02.3.tar.gz.sign

cd ~/buildroot
make qemu_x86_64_defconfig
make source
ls dl | wc -l
du -sh dl

## Hasil
- make source selesai tanpa error, jumlah berkas dl/: (51)
- Pustaka C toolchain: (BR2_TOOLCHAIN_BUILDROOT_GLIBC=y)
