# Persiapan Build Tahap 2 (Buildroot 2026.02.3)

## Syarat host
- Ubuntu 22.04/24.04 (VM atau native), RAM minimal 8 GB, disk kosong minimal 50 GB.
- Jalankan semua perintah sebagai user biasa. Jangan memakai root atau sudo untuk `make`.
- Anggota yang penyimpanannya tidak cukup tidak perlu memasang Buildroot. Cukup menulis file dan commit.
  Build dan uji dikerjakan penguji, yaitu anggota yang punya Buildroot.

## 1. Paket host
    sudo apt update
    sudo apt install -y build-essential git wget cpio unzip rsync bc file \
      libncurses-dev libssl-dev libelf-dev flex bison patch perl tar bzip2 xz-utils gawk \
      qemu-system-x86

## 2. Pasang Buildroot
    cd ~
    wget https://buildroot.org/downloads/buildroot-2026.02.3.tar.xz
    tar xf buildroot-2026.02.3.tar.xz
    ln -sfn ~/buildroot-2026.02.3 ~/buildroot
    grep -m1 'BR2_VERSION :=' ~/buildroot/Makefile      # harus: 2026.02.3

Versi harus sama di semua laptop.

## 3. Variabel
    echo 'export T2=$HOME/Kelompok-2/tahap2' >> ~/.bashrc
    echo 'export BR=$HOME/buildroot' >> ~/.bashrc
    source ~/.bashrc
    echo "T2=[$T2] BR=[$BR]"

## 4. Cache unduhan (opsional, mempercepat build pertama)
Unduh `dl-2026.02.3.tar` dari Google Drive kelompok (tautan ada di README_TAHAP2.md), lalu:

    sha256sum dl-2026.02.3.tar          # cocokkan dengan nilai di README_TAHAP2.md
    tar xf dl-2026.02.3.tar -C ~/buildroot/
    ls ~/buildroot/dl | head

## 5. Build
    cd ~/buildroot
    make BR2_EXTERNAL=$T2 iotgw_defconfig
    ./support/kconfig/merge_config.sh -m .config $T2/configs/fragments/*.txt 2>&1 | tee ~/merge.log
    grep -i 'not in final' ~/merge.log
    make olddefconfig
    make 2>&1 | tee ~/build.log

Build pertama memakan 1-3 jam. Jika `tahap2/scripts/build.sh` sudah ada, pakai skrip itu.

## 6. Jalankan
    $T2/run.sh

Keluar dari QEMU dengan Ctrl+A lalu X. Login memakai `root` atau `iot`.
Password ada di `configs/fragments/30-identity.txt` (root) dan `board/iotgw/users.table` (iot).

## Masalah umum
- `name 'IOTGW ' contains invalid chars`: ada spasi di akhir baris `name` pada `external.desc`.
- `You should not run make as root`: jangan memakai sudo.
- `mv: cannot overwrite non-directory 'buildroot'`: pakai `ln -sfn` seperti di langkah 2.
- `$BR` atau `$T2` kosong: jalankan `source ~/.bashrc`; kalau masih kosong, ulangi langkah 3.
- `Value requested for ... not in final .config`: nama opsi salah atau dependensinya belum terpenuhi.
- Rootfs penuh saat build: naikkan `BR2_TARGET_ROOTFS_EXT2_SIZE`.
- Antarmuka jaringan guest bernama `ens3`, bukan `eth0`. File `.network` harus memakai `Name=e*`.
- Prompt `iotgw login:` adalah guest di QEMU. Prompt `user@komputer:~$` adalah host. Jangan tertukar saat mengecek jaringan.
