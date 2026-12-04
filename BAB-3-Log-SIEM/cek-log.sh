#!/bin/bash
# CEK-LOG V4 - Garis Aesthetic, No Clear, No Jebol | BAB 3

PINK='\033[1;35m'
CYAN='\033[1;36m'
KUNING='\033[1;33m'
HIJAU='\033[1;32m'
MERAH='\033[1;31m'
PUTIH='\033[1;37m'
ABU='\033[0;90m'
RESET='\033[0m'

LOG="/var/log/sshd.log"

echo ""
echo -e "${PINK}  ═══════════════════════════════════════${RESET}"
echo -e "${PINK}  ▓▓▓  CEKLOG - PENJAGA SSH ASLI  ▓▓▓${RESET}"
echo -e "${PINK}  ═══════════════════════════════════════${RESET}"
echo -e "  ${ABU}Log : $LOG${RESET}"
echo ""

if [ ! -f "$LOG" ]; then
  echo -e "  ${MERAH}Log tidak ketemu!${RESET}"
  exit 1
fi

GAGAL=$(grep -c "Failed" "$LOG" 2>/dev/null || echo 0)
BERHASIL=$(grep -c "Accepted" "$LOG" 2>/dev/null || echo 0)

echo -e "  ${MERAH}┌─ [X] GAGAL LOGIN ─────────────────────${RESET}"
if [ "$GAGAL" -eq 0 ]; then
  echo -e "  ${HIJAU}Belum ada yang gagal login. Aman!${RESET}"
else
  grep "Failed" "$LOG" | tail -5 | sed 's/^/  /'
fi
echo -e "  ${MERAH}└────────────────────────────────────${RESET}"
echo ""

echo -e "  ${HIJAU}┌─ [✓] BERHASIL LOGIN ──────────────────${RESET}"
if [ "$BERHASIL" -eq 0 ]; then
  echo -e "  ${KUNING}Belum ada yang berhasil login.${RESET}"
else
  grep "Accepted" "$LOG" | tail -5 | sed 's/^/  /'
fi
echo -e "  ${HIJAU}└────────────────────────────────────${RESET}"
echo ""

echo -e "  ${PINK}┌─ [=] RINGKASAN ───────────────────────${RESET}"
echo -e "  ${MERAH}Gagal login    : $GAGAL x${RESET}"
echo -e "  ${HIJAU}Berhasil login : $BERHASIL x${RESET}"
echo -e "  ${KUNING}Top IP Gagal :${RESET}"
grep "Failed" "$LOG" 2>/dev/null | grep -oE "from [0-9.]+" | sort | uniq -c | sort -nr | head -3 | sed 's/^/    /'
echo -e "  ${PINK}└────────────────────────────────────${RESET}"
echo ""

echo -e "  ${CYAN}┌─ [≡] 20 LOG TERAKHIR ──────────────────${RESET}"
tail -20 "$LOG" | sed 's/^/  /'
echo -e "  ${CYAN}└────────────────────────────────────${RESET}"
echo ""

if [ "$GAGAL" -gt 20 ]; then
  echo -e "  ${MERAH}[!] BAHAYA: Gagal login banyak banget! Gas Hardening BAB 6!${RESET}"
elif [ "$GAGAL" -gt 0 ]; then
  echo -e "  ${KUNING}[!] WASPADA: Ada yang nyoba-nyoba!${RESET}"
else
  echo -e "  ${HIJAU}[✓] AMAN: Belum ada yang nyoba bobol!${RESET}"
fi
echo ""
