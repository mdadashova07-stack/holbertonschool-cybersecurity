#!/bin/bash
if ! dpkg -s "$1" >/dev/null 2>&1; then
    apt-get update
    apt-get install -y "${1}"
fi
sed -i '/pam_pwquality.so/d' "$2"
echo "password requisite pam_pwquality.so retry=3 minlen=12 minclass=3" >> "$2"

