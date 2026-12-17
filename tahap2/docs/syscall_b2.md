# Syscall B2: get_ctxsw (Kelompok 2, token 002)

- Kernel: Linux 6.18.7 (versi yang dipakai Buildroot 2026.02.3)
- Nomor syscall (x86_64): 548
- Tanda tangan: long get_ctxsw(pid_t pid, struct ctxsw_info *out)
- pid = 0 berarti proses pemanggil
- Struct (harus sama di kernel dan user space):
    unsigned long voluntary, involuntary, total; char token[16];
- Return: 0 sukses, -ESRCH proses tidak ada, -EFAULT alamat user tidak valid
- Keluaran kernel: field token = "002" dan baris dmesg "[IOTGW token 002] get_ctxsw ..."

## File yang diubah (patch 0001-add-get_ctxsw-syscall.patch)
- arch/x86/entry/syscalls/syscall_64.tbl: entri 548 common get_ctxsw sys_get_ctxsw
- include/linux/syscalls.h: prototipe sys_get_ctxsw
- kernel/Makefile: obj-y += get_ctxsw.o
- kernel/get_ctxsw.c: implementasi syscall (file baru)

## Mekanisme
1. Program memanggil syscall(548, pid, &info); instruksi `syscall` pindah dari user mode ke kernel mode.
2. Kernel memilih fungsi dari tabel syscall berdasarkan nomor 548 (entri syscall_64.tbl).
3. Fungsi mencari task_struct lewat find_task_by_vpid di bawah rcu_read_lock.
4. Menyalin nvcsw (voluntary) dan nivcsw (involuntary) dari task_struct.
5. copy_to_user menyalin hasil ke memori proses; kembali ke user mode.

## Bukti integrasi build
- Patch dikompilasi di salinan kernel bersih: kernel/get_ctxsw.o ter-compile tanpa error dan syscalls_64.h memuat __SYSCALL(548, sys_get_ctxsw).
- Setelah make linux-dirclean, make linux-patch menerapkan patch otomatis lewat BR2_GLOBAL_PATCH_DIR dan kernel/get_ctxsw.c muncul dari patch.
