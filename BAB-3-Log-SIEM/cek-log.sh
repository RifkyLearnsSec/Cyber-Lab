#!/bin/bash
# BAB 3 - Cek Log SSH Proot
# Di Proot, log ada di sshd.log, bukan auth.log!

LOG=""
if [ -f /var/log/sshd.log ]; then
  LOG="/var/log/sshd.log"
elif [ -f /var/log/auth.log ]; then
  LOG="/var/log/auth.log"
else
  echo "Log gak ketemu! Cek /var/log/ dulu"
  exit 1
fi

echo "Log yang dipake: $LOG"
echo "=== GAGAL LOGIN ==="
grep "Failed" $LOG | tail -20
echo ""
echo "=== BERHASIL LOGIN ==="
grep "Accepted" $LOG | tail -20
echo ""
echo "=== JUMLAH GAGAL ==="
grep -c "Failed" $LOG
echo "=== 20 LOG TERAKHIR ==="
tail -20 $LOG
