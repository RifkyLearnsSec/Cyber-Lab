# BAB 6 - Hardening

Kunci Debian biar cuma bisa dimasukin pake SSH Key!

## Cara Pake
1. Pastikan Key udah jalan: `ssh -p 2222 root@127.0.0.1 "echo KEY-JALAN"` (harus tanpa password)
2. Jalanin: `ssh -p 2222 root@127.0.0.1 "bash -s" < harden.sh`
3. Tes password harus gagal: `ssh -p 2222 -o PreferredAuthentications=password -o PubkeyAuthentication=no root@127.0.0.1`
4. Tes Key masih bisa: `ssh -p 2222 root@127.0.0.1 "echo MASIH-BISA-MASUK"`

## Yang Dilakuin
- PasswordAuthentication no
- PermitRootLogin prohibit-password
- MaxAuthTries 3
- LoginGraceTime 30
- Backup di /etc/ssh/sshd_config.bak
