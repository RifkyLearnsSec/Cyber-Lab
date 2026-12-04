BAB 3 - Log / SIEM (Proot)

Log SSH di Proot ada di /var/log/sshd.log
Bukan di /var/log/auth.log, soalnya rsyslog gak jalan di Proot.

CARA INSTALL (Cuma 1x):
cd BAB-3-Log-SIEM
bash install.sh

CARA PAKE (Tiap hari, 1 kata doang):
ceklog

CARA MANUAL (Tanpa Install):
./cek-log.sh

ISI SCRIPT:
- Cari Failed (gagal login)
- Cari Accepted (berhasil login)
- Hitung jumlah gagal
- Liat 20 log terakhir
