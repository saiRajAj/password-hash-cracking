#!/bin/bash

echo "====================================================="
echo " Password & Hash Cracking (Ethical Lab - Fixed)      "
echo "====================================================="

echo "[1/7] Preparing workspace..."
rm -f hashes.txt md5.txt sha1.txt
touch hashes.txt md5.txt sha1.txt
chmod 644 hashes.txt md5.txt sha1.txt

echo "[2/7] Creating sample passwords (lab only)..."
echo -n "password123" | md5sum | awk '{print $1}' > md5.txt
echo -n "admin" | sha1sum | awk '{print $1}' > sha1.txt

cat md5.txt sha1.txt > hashes.txt

echo "Hashes created:"
cat hashes.txt

echo "[3/7] Identifying hash types..."
hashid hashes.txt

echo "[4/7] Ensuring wordlist is available..."
if [ ! -f /usr/share/wordlists/rockyou.txt ]; then
    sudo gzip -d /usr/share/wordlists/rockyou.txt.gz
fi

echo "[5/7] Cracking MD5 hash using Hashcat..."
hashcat -m 0 -a 0 md5.txt /usr/share/wordlists/rockyou.txt --force --quiet

echo "[6/7] Cracking SHA-1 hash using Hashcat..."
hashcat -m 100 -a 0 sha1.txt /usr/share/wordlists/rockyou.txt --force --quiet

echo "[7/7] Cracking hashes using John the Ripper..."
john --format=Raw-MD5 md5.txt --wordlist=/usr/share/wordlists/rockyou.txt --quiet
john --format=Raw-SHA1 sha1.txt --wordlist=/usr/share/wordlists/rockyou.txt --quiet

echo "Cracked passwords:"
john --show --format=Raw-MD5 md5.txt
john --show --format=Raw-SHA1 sha1.txt

echo "====================================================="
echo " Project Completed Successfully                     "
echo "====================================================="
echo " NOTE: Educational use only"
