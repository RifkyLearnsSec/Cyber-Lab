#!/bin/bash
# HARDEN V1 - Cyberpunk Neon V4, No Clear | BAB 6

PINK='\033[1;35m'
CYAN='\033[1;36m'
KUNING='\033[1;33m'
HIJAU='\033[1;32m'
PUTIH='\033[1;37m'
RESET='\033[0m'

echo ""
echo -e "${PINK}  ═══════════════════════════════════════${RESET}"
echo -e "${PINK}  ▓▓▓  HARDEN - KUNCI DEBIAN LU  ▓▓▓${RESET}"
echo -e "${PINK}  ═══════════════════════════════════════${RESET}"
echo ""

CFG="/etc/ssh/sshd_config"

echo -e "  ${CYAN}┌─ [1] BACKUP ─────────────────────────${RESET}"
cp $CFG $CFG.bak
echo -e "  Backup di: $CFG.bak"
echo -e "  ${CYAN}└────────────────────────────────────${RESET}"
echo ""

echo -e "  ${KUNING}┌─ [2] KUNCI PASSWORD ──────────────────${RESET}"
sed -i 's/^#*PasswordAuthentication.*/PasswordAuthentication no/' $CFG
sed -i 's/^#*PermitRootLogin.*/PermitRootLogin prohibit-password/' $CFG
sed -i 's/^#*MaxAuthTries.*/MaxAuthTries 3/' $CFG
sed -i 's/^#*LoginGraceTime.*/LoginGraceTime 30/' $CFG
grep -E "PasswordAuthentication|PermitRootLogin|MaxAuthTries|LoginGraceTime" $CFG | sed 's/^/  /'
echo -e "  ${KUNING}└────────────────────────────────────${RESET}"
echo ""

echo -e "  ${HIJAU}┌─ [3] RESTART SSH ─────────────────────${RESET}"
service ssh restart
echo -e "  SSH udah di-restart!"
echo -e "  ${HIJAU}└────────────────────────────────────${RESET}"
echo ""
echo -e "  ${PINK}┌─ [✓] BERES ───────────────────────────${RESET}"
echo -e "  ${PUTIH}Sekarang Debian cuma bisa dimasukin pake SSH Key!${RESET}"
echo -e "  ${PUTIH}Login pake password bakal ditolak!${RESET}"
echo -e "  ${PINK}└────────────────────────────────────${RESET}"
echo ""
