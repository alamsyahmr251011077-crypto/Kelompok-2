#!/bin/sh
echo "== Info =="; uname -a
echo "== RAM (MB) =="; free -m
echo "== Uptime (detik) =="; cat /proc/uptime
echo "== Waktu boot =="; systemd-analyze 2>/dev/null || echo "systemd-analyze tidak tersedia"
echo "== Port terbuka =="; ss -tuln 2>/dev/null || netstat -tuln
echo "== Layanan berjalan =="; systemctl list-units --type=service --state=running --no-pager
echo "== Jumlah proses =="; ps | wc -l
