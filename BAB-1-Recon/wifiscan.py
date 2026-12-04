#!/usr/bin/env python3
import subprocess
import sys
from concurrent.futures import ThreadPoolExecutor

# Cara pake: python3 wifiscan.py 192.168.1
# Artinya: scan 192.168.1.1 sampe 192.168.1.254

if len(sys.argv) < 2:
    print("Cara pake: python3 wifiscan.py 192.168.1")
    print("Lihat Gateway lu di Pengaturan > WiFi. Kalau Gateway 192.168.1.1, ketik 192.168.1")
    sys.exit()

base = sys.argv[1]
print(f"[*] Lagi scan WiFi {base}.0/24 ... ada 254 rumah yang dicek")
print(f"[*] Sabar ya, ini 10-20 detik ...")
print("")

hidup = []

def cek_ip(i):
    ip = f"{base}.{i}"
    # Pake ping 1x doang, timeout 1 detik
    hasil = subprocess.run(["ping", "-c1", "-W1", ip], capture_output=True, text=True)
    if "1 packets received" in hasil.stdout or "1 received" in hasil.stdout:
        print(f"[+] HIDUP: {ip}")
        hidup.append(ip)
        return ip
    return None

with ThreadPoolExecutor(max_workers=50) as ex:
    for i in range(1, 255):
        ex.submit(cek_ip, i)

print("")
print(f"[*] SELESAI! Total yang pake WiFi lu: {len(hidup)} perangkat")
print(f"[*] Daftarnya: {hidup}")
