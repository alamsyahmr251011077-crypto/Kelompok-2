# Proyek SO - Kelompok 2 (Topik 3: Distro Pengembang IoT)

Token kelompok: 002

## Anggota
| No | Nama | Peran |
|---|---|---|
| 1 | Sayyid As'ad | Membuat Struktur folder, README, .gitignore, customize.sh, daftar paket, konfigurasi |
| 2 | Muhammad Raihan Alamsyah | Hapus paket |
| 3 | Firmansyah | Paket MQTT dan jaringan |
| 4 | Muhammad Reihan | Paket Pemrograman |
| 5 | Klara Airelin Kele | Paket Serial dan Data |
| 6 | Yuninda Pabaru' | Tambah Skrip Desktop Ringan XCFE |
| 7 | Akram Muis | Tambah skrip nama distro nexus, dan logo |
| 8 | Muhammad Aisar Idhan Nur | Tambah Skrip Wallpaper, Nexus OS, Gambar dan alasan |
| 9 | Charistheo Rehaliel Cahyono | Tambah Skrip Bahasa, Zona Waktu, Template pengguna, dan alasan |
| 10 | Muhammad Saeed | Tambah Skrip First-login dan alasan |
| 11 | Vincensius Chandra Pratama | Tambah catatan alasan boot splash |

## Versi
- ISO induk: xubuntu-22.04.5-desktop-amd64.iso
  SHA256: 864e2cf7f23a9e76a8e56d9187af5654d0155bac449e9e3063c696ec1281346c
- Nama distro hasil: Nexus 1.0
- Alat Tahap 1: Cubic
- Buildroot: LTS 2026.02

## Struktur
- tahap1/ : skrip dan konfigurasi distro (scripts/, alasan/, assets/)
- tahap2/ : Buildroot (defconfig, overlay, patch kernel, program uji)
- laporan/ : bahan laporan


## Langkah build Tahap 1

### 1. Persiapan repositori dan lingkungan build

1. Clone repositori GitHub:
   ```bash
   git clone https://github.com/alamsyahmr251011077-crypto/Kelompok-2.git
   cd Kelompok-2
   ```
2. Siapkan VM Linux sebagai mesin build.
3. Pastikan Cubic versi 2026.09.110 sudah terpasang melalui PPA resmi.
4. Siapkan ISO induk **Xubuntu 22.04.5** dan periksa checksum SHA256 untuk memastikan file ISO tidak rusak.

### 2. Membuat project di Cubic

1. Jalankan Cubic dan buat project baru pada direktori kerja yang masih kosong.
2. Pilih ISO induk Xubuntu 22.04.5.
3. Atur informasi ISO sebagai berikut:
   - Nama file: `nexus-os-1.0.iso`
   - Volume ID: `Nexus`
   - Release: `1.0`
   - Disk Name: `Nexus 1.0`
4. Lanjutkan proses hingga masuk ke terminal kustomisasi Cubic.

### 3. Menyalin skrip dan aset

Salin file dari repositori ke lingkungan terminal Cubic dengan susunan berikut:

- Seluruh skrip dari `tahap1/scripts/` ke `/root/scripts/`.
- Seluruh aset dari `tahap1/assets/` ke `/root/assets/`.
- File `customize.sh` ke `/root/customize.sh`.

Pastikan seluruh skrip dan aset sudah tersedia sebelum menjalankan proses kustomisasi.

### 4. Menjalankan kustomisasi distro

Jalankan perintah berikut pada terminal Cubic:

```bash
bash /root/customize.sh
```

File `customize.sh` akan menjalankan seluruh skrip kustomisasi secara berurutan, mulai dari penghapusan paket yang tidak diperlukan, pemasangan paket IoT, konfigurasi desktop XFCE, pengaturan identitas Nexus, hingga konfigurasi boot splash dan layar login.

Pastikan proses berakhir dengan tulisan:

```text
Semua skrip selesai.
```

Tidak boleh ada pesan `GAGAL` selama proses kustomisasi berlangsung.


### 5. Menghasilkan ISO Nexus

1. Bersihkan file sementara dan cache APT setelah proses kustomisasi selesai.
2. Lanjutkan ke tahap pembuatan ISO pada Cubic.
3. Pilih metode kompresi **xz**.
4. Klik **Generate** untuk memulai proses pembuatan ISO.
5. Setelah selesai, pastikan file `nexus-os-1.0.iso` berhasil dibuat.


### 6. Pengujian ISO

Lakukan pengujian menggunakan VirtualBox dengan langkah berikut:

1. **Pengujian Live Session:** Boot VM menggunakan ISO Nexus dan periksa apakah sistem berhasil masuk ke desktop.
2. Periksa identitas distro dan konfigurasi desktop, kemudian uji pengiriman pesan MQTT menggunakan Mosquitto.
3. **Pengujian instalasi:** Instal Nexus ke disk virtual berkapasitas 25 GB sampai proses instalasi selesai.
4. **Pengujian setelah instalasi:** Boot VM dari disk virtual dan periksa kembali nama distro, wallpaper, folder `iot-projects`, serta fitur first-login.

### 7. Pengukuran hasil

Setelah pengujian selesai, catat ukuran ISO, penggunaan RAM saat idle, waktu boot, jumlah paket, dan port yang terbuka sebagai data untuk analisis perbandingan pada Tahap 3.

---

# Tahap 2 – IoT Gateway (Buildroot)

Pada Tahap 2, pengembangan Nexus OS dilanjutkan dengan membangun sistem Linux minimal menggunakan Buildroot. Berbeda dengan Tahap 1 yang menggunakan distro berbasis desktop XFCE, Tahap 2 berfokus pada sistem IoT Gateway yang ringan dan berjalan melalui emulator QEMU.

Sistem ini dibangun menggunakan arsitektur x86_64 dengan kernel Linux yang telah dimodifikasi serta menggunakan systemd sebagai init system.

## Spesifikasi Sistem

| Komponen | Keterangan |
|---|---|
| Nama Sistem | IoT Gateway |
| Build System | Buildroot LTS 2026.02.3 |
| Kernel | Linux 6.18.7 |
| Arsitektur | x86_64 |
| Init System | systemd |
| Emulator | QEMU |
| RAM QEMU | 512 MB |
| CPU QEMU | 2 Core |
| Root Filesystem | ext2 |
| Token Kelompok | 002 |

## Fitur dan Kustomisasi

### 1. IoT Gateway dengan MQTT

Menggunakan Mosquitto sebagai broker MQTT untuk komunikasi antarperangkat IoT.

### 2. Sensor Simulator

Menggunakan Python 3 dan paho-mqtt untuk menjalankan simulator sensor suhu dan kelembapan.

Simulator mengirimkan data secara otomatis setiap 5 detik melalui topic:

`iotgw/sensor/dht`

Data yang dikirim meliputi:
- Temperatur (`temp_c`)
- Kelembapan (`humidity`)
- Timestamp (`ts`)
- Token kelompok (`token`)

### 3. Systemd Service

Mosquitto dan sensor simulator dikonfigurasi sebagai layanan systemd agar berjalan otomatis ketika sistem melakukan boot.

### 4. Manajemen Pengguna

Sistem menggunakan hostname `iotgw` dan menyediakan pengguna non-root bernama `iot`.

Banner login menampilkan identitas:

`IoT Gateway Kelompok 2 - Token 002`

### 5. Reduksi Kernel

Dilakukan pengurangan konfigurasi kernel dengan menonaktifkan sejumlah fitur yang tidak diperlukan oleh sistem IoT Gateway.

Hasil reduksi ukuran kernel:

| Konfigurasi | Ukuran |
|---|---:|
| Baseline | 6.665.216 byte |
| Setelah Reduksi | 5.751.808 byte |
| Penghematan | 13,70% |

### 6. Modifikasi Kernel – System Call get_ctxsw

Menambahkan system call baru bernama `get_ctxsw` dengan nomor syscall 548 (jenis B2).

System call ini digunakan untuk membaca jumlah context switch suatu proses, meliputi:
- Voluntary context switch.
- Involuntary context switch.
- Total context switch.

Pengujian dilakukan menggunakan program `ctxsw-test`.

## Struktur Direktori Tahap 2

```text
tahap2/
├── configs/
│   ├── iotgw_defconfig
│   └── fragments/
├── board/
│   └── iotgw/
│       ├── overlay/
│       ├── users.table
│       └── fragments/
├── package/
│   ├── ctxsw-test/
│   └── sensor-sim/
├── patches/
│   └── linux/
├── scripts/
│   └── check_kernel_opts.sh
├── docs/
├── run.sh
├── PERSIAPAN.md
├── external.desc
├── external.mk
└── Config.in
```

## Cara Build dan Menjalankan Sistem

### Persiapan

Pastikan Buildroot 2026.02.3 telah tersedia pada lingkungan Linux.

Clone repository:

```bash
git clone https://github.com/alamsyahmr251011077-crypto/Kelompok-2.git
```

Atur lokasi external tree:

```bash
export T2=$HOME/Kelompok-2/tahap2
```

### Konfigurasi Buildroot

Masuk ke direktori Buildroot:

```bash
cd ~/buildroot
```

Jalankan konfigurasi:

```bash
make BR2_EXTERNAL=$T2 iotgw_defconfig
```

Gabungkan seluruh fragmen konfigurasi:

```bash
./support/kconfig/merge_config.sh -m .config $T2/configs/fragments/*.txt
```

Perbarui konfigurasi:

```bash
make olddefconfig
```

### Build Sistem

Jalankan proses build:

```bash
make 2>&1 | tee ~/build.log
```

### Menjalankan IoT Gateway

Setelah proses build selesai, jalankan:

```bash
$T2/run.sh
```

Sistem akan dijalankan melalui QEMU menggunakan kernel `bzImage` dan root filesystem `rootfs.ext2`.

Untuk keluar dari QEMU tekan:

`Ctrl + A`, kemudian `X`.

## Hasil Pengujian

Berdasarkan pengujian Tahap 2, diperoleh hasil sebagai berikut:

| Parameter | Hasil |
|---|---:|
| Jumlah Paket | 24 |
| Ukuran Kernel | 5.751.808 byte |
| Ukuran Root Filesystem | 400 MB |
| Root Filesystem Terpakai | 73,7 MB |
| Penggunaan RAM Saat Idle | 35–36 MB |
| Rata-rata Waktu Boot | 16,101 detik |
| Penghematan Ukuran Kernel | 13,70% |

Pengujian juga membuktikan bahwa:
- Sistem berhasil melakukan boot hingga login.
- Mosquitto dan sensor simulator berjalan otomatis.
- Jaringan mendapatkan alamat IP melalui DHCP.
- System call `get_ctxsw` berhasil dijalankan.
- Hasil system call sesuai dengan data context switch pada `/proc/<pid>/status`.
- Penanganan PID yang tidak ditemukan berjalan dengan benar.

## Catatan Keamanan

Mosquitto pada konfigurasi pengujian masih menggunakan `allow_anonymous true` untuk mempermudah pengujian komunikasi MQTT. Konfigurasi ini ditujukan untuk lingkungan pengembangan dan bukan konfigurasi produksi.

---
