#!/bin/bash
# Installer BAB 2 SSH - Buat temen yang males ketik panjang-panjang
echo "Lagi masang sshlab..."
chmod +x ssh-lab.sh
ln -sf $PWD/ssh-lab.sh $PREFIX/bin/sshlab
chmod +x $PREFIX/bin/sshlab
echo ""
echo "BERHASIL! Sekarang tinggal ketik:"
echo "  sshlab"
echo "Terus Enter, Enter, langsung masuk Debian!"
