#!/bin/bash
# BAN V2 - Fail2Ban Mini + Whitelist - Cyberpunk Neon V4, No Clear | BAB 7

PINK='\033[1;35m'
CYAN='\033[1;36m'
KUNING='\033[1;33m'
HIJAU='\033[1;32m'
MERAH='\033[1;31m'
PUTIH='\033[1;37m'
RESET='\033[0m'

LOG="/var/log/sshd.log"
HONEY="/root/honeypot.log"
BANFILE="/root/banned.txt"
touch $BANFILE

echo ""
echo -e "${PINK}  ═══════════════════════════════════════${RESET}"
echo -e "${PINK}  ▓▓▓  FAIL2BAN MINI - SATPAM GALAK  ▓▓▓${RESET}"
echo -e "${PINK}  ═══════════════════════════════════════${RESET}"
echo ""

echo -e "  ${CYAN}┌─ [1] SCAN LOG - CARI MALING ───────────${RESET}"
grep -h -oE "from [0-9]+\.[0-9]+\.[0-9]+\.[0-9]+" $LOG $HONEY 2>/dev/null | awk '{print $2}' | sort | uniq -c | sort -nr > /tmp/ban_scan.txt
grep -h -oE "dari IP [0-9]+\.[0-9]+\.[0-9]+\.[0-9]+" $HONEY 2>/dev/null | awk '{print $3}' | sort | uniq -c | sort -nr >> /tmp/ban_scan.txt

if [ ! -s /tmp/ban_scan.txt ]; then
  echo -e "  ${HIJAU}Gak ada yang nyoba nyerang! Aman!${RESET}"
else
  cat /tmp/ban_scan.txt | while read JUMLAH IP; do
    echo -e "  ${PUTIH}IP $IP -> $JUMLAH kali gagal${RESET}"
  done
fi
echo -e "  ${CYAN}└────────────────────────────────────${RESET}"
echo ""

echo -e "  ${KUNING}┌─ [2] BAN - YANG 3X LANGSUNG DITENDANG ─${RESET}"
cat /tmp/ban_scan.txt | while read JUMLAH IP; do
  if [ "$IP" = "127.0.0.1" ]; then
    echo -e "  ${HIJAU}[WHITELIST] $IP - Ini lu sendiri, gak di-ban!${RESET}"
    continue
  fi
  if [ "$JUMLAH" -ge 3 ]; then
    if ! grep -q "$IP" $BANFILE; then
      echo "$IP" >> $BANFILE
      echo -e "  ${MERAH}[BANNED] $IP - $JUMLAH kali gagal! DI-BLOKIR!${RESET}"
      iptables -A INPUT -s $IP -j DROP 2>/dev/null || echo "$IP" >> /etc/hosts.deny
    else
      echo -e "  ${MERAH}[UDAH DI-BAN] $IP - masih di daftar banned!${RESET}"
    fi
  else
    echo -e "  ${HIJAU}[AMAN] $IP - baru $JUMLAH kali, belum di-ban (batas 3x)${RESET}"
  fi
done
echo -e "  ${KUNING}└────────────────────────────────────${RESET}"
echo ""

echo -e "  ${PINK}┌─ [✓] DAFTAR BANNED SEKARANG ───────────${RESET}"
if [ ! -s $BANFILE ]; then
  echo -e "  ${HIJAU}Belum ada yang di-ban!${RESET}"
else
  cat $BANFILE | sed 's/^/  BANNED: /'
fi
echo -e "  ${PINK}└────────────────────────────────────${RESET}"
echo ""
