#!/bin/bash
# INSTALL BAB 7 - Fail2Ban Mini V2
echo "Install BAB 7 Fail2Ban Mini..."
chmod +x ban.sh
echo "Cara pake:"
echo "  ssh -p 2222 root@127.0.0.1 \"bash -s\" < ban.sh"
echo "Unban semua:"
echo "  ssh -p 2222 root@127.0.0.1 \"echo > /root/banned.txt\""
