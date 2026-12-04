#!/bin/bash
# NmapTols.sh - by RifkyLearnsSec - Cyberpunk V4 - Pake Script Terus

PINK='\033[1;35m'
CYAN='\033[1;36m'
HIJAU='\033[1;32m'
KUNING='\033[1;33m'
MERAH='\033[1;31m'
PUTIH='\033[1;37m'
RESET='\033[0m'

echo -e "${PINK}========================================${RESET}"
echo -e "${CYAN}  NmapTols - Cyberpunk Edition${RESET}"
echo -e "${PINK}========================================${RESET}"
echo ""
echo -e "${CYAN}[?] Masukkan IP Target:${RESET}"
echo -e "${PUTIH}    Contoh Lab: 127.0.0.1 | Contoh WiFi: 192.168.1.36${RESET}"
read -p "    IP: " IP
if [ -z "$IP" ]; then IP="127.0.0.1"; fi
echo ""
echo -e "${PINK}-- MENU --${RESET}"
echo -e "${HIJAU}1. Cek Port 2222 doang (Lab Kita)${RESET}"
echo -e "${KUNING}2. Scan Semua Port (1-65535) - Keluar Semua${RESET}"
echo -e "${CYAN}3. Scan Port Umum + Versi Service${RESET}"
echo ""
read -p "Pilih [1-3]: " PILIH
echo ""
echo -e "${CYAN}[*] Target: $IP${RESET}"
echo -e "${PINK}----------------------------------------${RESET}"

if [ "$PILIH" = "1" ]; then
  echo -e "${HIJAU}[+] Mode: Cek 1 Port doang (2222)${RESET}"
  echo -e "${PUTIH}Ini cuma ngetok 1 pintu, jadi hasilnya cuma 1 baris${RESET}"
  timeout 3 bash -c 'cat < /dev/null > /dev/tcp/127.0.0.1/2222 && echo OPEN - Pintu 2222 Kebuka || echo CLOSED - Pintu 2222 Ketutup'
  # Kalau IP-nya bukan 127.0.0.1, pake nmap buat IP itu
  if [ "$IP" != "127.0.0.1" ]; then
    nmap -Pn -sT $IP -p 2222 -sV
  fi
elif [ "$PILIH" = "2" ]; then
  echo -e "${KUNING}[+] Mode: Scan SEMUA Port${RESET}"
  echo -e "${PUTIH}Ini ngetok semua pintu 1-65535, jadi hasilnya keluar semua${RESET}"
  echo -e "${PUTIH}Tunggu agak lama ya bro...${RESET}"
  nmap -Pn -sT $IP -p- -sV -T4
else
  echo -e "${CYAN}[+] Mode: Scan Port Umum${RESET}"
  nmap -Pn -sT $IP -p 80,443,22,2222,8080 -sV
fi

echo ""
echo -e "${PINK}----------------------------------------${RESET}"
echo -e "${HIJAU}[✓] SELESAI - Pake Script Terus!${RESET}"
echo -e "${PINK}----------------------------------------${RESET}"
