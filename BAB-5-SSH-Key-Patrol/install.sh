#!/bin/bash
echo "[*] Pasang patrol di Termux..."
cat > $PREFIX/bin/patrol << 'ENDOFFILE'
#!/bin/bash
ssh -p 2222 root@127.0.0.1 "bash -s" < ~/Cyber-Lab/BAB-5-SSH-Key-Patrol/patrol.sh
ENDOFFILE
chmod +x $PREFIX/bin/patrol
echo "[*] Pasang patrol di Debian..."
scp -P 2222 ~/Cyber-Lab/BAB-5-SSH-Key-Patrol/patrol.sh root@127.0.0.1:/root/patrol.sh
cat > ~/patrol << 'ENDOFFILE2'
#!/bin/bash
bash /root/patrol.sh
ENDOFFILE2
scp -P 2222 ~/patrol root@127.0.0.1:/usr/local/bin/patrol
ssh -p 2222 root@127.0.0.1 "chmod +x /root/patrol.sh /usr/local/bin/patrol"
echo "[✓] Beres! Tinggal ketik: patrol"
