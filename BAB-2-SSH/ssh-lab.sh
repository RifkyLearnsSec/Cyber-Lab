#!/bin/bash
# BAB 2 - SSH Lab Proot
# Attacker: Ubuntu | Victim: Debian | Port: 2222

echo "=== CEK SSH DI DEBIAN (Victim) ==="
echo "Jalankan di Debian dulu:"
echo "  service ssh start"
echo "  ip a"
echo ""
echo "=== NYAMBUNG DARI UBUNTU (Attacker) ==="
echo "  ssh -p 2222 root@127.0.0.1"
echo ""
read -p "IP Target (default 127.0.0.1): " IP
IP=${IP:-127.0.0.1}
read -p "User (default root): " USER
USER=${USER:-root}
echo "Nyambung ke $USER@$IP..."
ssh -p 2222 $USER@$IP
