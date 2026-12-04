#!/bin/bash
echo "Lagi masang ceklog..."
chmod +x cek-log.sh
ln -sf $PWD/cek-log.sh $PREFIX/bin/ceklog
chmod +x $PREFIX/bin/ceklog
echo ""
echo "BERHASIL! Sekarang tinggal ketik:"
echo "  ceklog"
echo "Langsung keliatan siapa yang gagal login!"
