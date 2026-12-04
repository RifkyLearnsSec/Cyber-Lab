#!/bin/bash
# PATROL V4 - Garis Aesthetic, No Clear, No Jebol | BAB 5

PINK='\033[1;35m'
CYAN='\033[1;36m'
KUNING='\033[1;33m'
HIJAU='\033[1;32m'
MERAH='\033[1;31m'
PUTIH='\033[1;37m'
ABU='\033[0;90m'
RESET='\033[0m'

SSHLOG="/var/log/sshd.log"
if [ -f "/root/honeypot.log" ]; then HONEY="/root/honeypot.log"
elif [ -f "./honeypot.log" ]; then HONEY="./honeypot.log"
else HONEY="/root/honeypot.log"; fi

# NO clear! Biar history gak kehapus!

echo ""
echo -e "${PINK}  ═══════════════════════════════════════${RESET}"
echo -e "${PINK}  ▓▓▓  PATROL - PENJAGA LAB CYBER  ▓▓▓${RESET}"
echo -e "${PINK}  ═══════════════════════════════════════${RESET}"
echo ""

echo -e "  ${CYAN}┌─ [1] SSH ASLI ───────────────────────${RESET}"
if [ ! -f "$SSHLOG" ]; then
  echo -e "  ${MERAH}Log SSH tidak ketemu!${RESET}"
else
  GAGAL=$(grep -c "Failed" "$SSHLOG" 2>/dev/null || echo 0)
  BERHASIL=$(grep -c "Accepted" "$SSHLOG" 2>/dev/null || echo 0)
  echo -e "  ${MERAH}Gagal : $GAGAL x  ${HIJAU}Berhasil : $BERHASIL x${RESET}"
  echo -e "  ${KUNING}Top IP Gagal :${RESET}"
  grep "Failed" "$SSHLOG" 2>/dev/null | grep -oE "from [0-9.]+" | sort | uniq -c | sort -nr | head -3 | sed 's/^/    /'
  echo -e "  ${KUNING}5x Gagal terakhir :${RESET}"
  grep "Failed" "$SSHLOG" 2>/dev/null | tail -5 | sed 's/^/    /'
fi
echo -e "  ${CYAN}└────────────────────────────────────${RESET}"
echo ""

echo -e "  ${PINK}┌─ [2] HONEYPOT JEBAKAN ────────────────${RESET}"
if [ ! -f "$HONEY" ]; then
  echo -e "  ${MERAH}Honeypot log tidak ketemu!${RESET}"
else
  BUKA=$(grep -c "BUKA" "$HONEY" 2>/dev/null || echo 0)
  NEBAK=$(grep -c "NEBAK" "$HONEY" 2>/dev/null || echo 0)
  echo -e "  ${CYAN}Dibuka : $BUKA x  ${MERAH}Ditebak : $NEBAK x${RESET}"
  echo -e "  ${KUNING}Top Password ditebak :${RESET}"
  grep "NEBAK" "$HONEY" 2>/dev/null | grep -oE "password=[^ ]+" | sort | uniq -c | sort -nr | head -5 | sed 's/^/    /'
  echo -e "  ${KUNING}10x Tebakan terakhir :${RESET}"
  grep "NEBAK" "$HONEY" 2>/dev/null | tail -10 | sed 's/^/    /'
fi
echo -e "  ${PINK}└────────────────────────────────────${RESET}"
echo ""

echo -e "  ${PINK}┌─ [3] STATUS LAB ──────────────────────${RESET}"
if [ "${NEBAK:-0}" -gt 20 ] || [ "${GAGAL:-0}" -gt 20 ]; then
  echo -e "  ${MERAH}[!] BAHAYA: Banyak yang nyoba bobol! Gas Hardening BAB 6!${RESET}"
elif [ "${NEBAK:-0}" -gt 0 ] || [ "${GAGAL:-0}" -gt 0 ]; then
  echo -e "  ${KUNING}[!] WASPADA: Ada yang nyoba-nyoba, honeypot bekerja!${RESET}"
else
  echo -e "  ${HIJAU}[✓] AMAN: Belum ada yang nyoba bobol.${RESET}"
fi
echo -e "  ${PINK}└────────────────────────────────────${RESET}"
echo ""
