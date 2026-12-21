#!/usr/bin/env bash
set -e
if [ "$EUID" -ne 0 ]; then
    echo "Uruchom przez sudo na lab-server."
    exit 1
fi

# Tylko właściciel może odczytać nową kopię.
umask 077
folder=/var/backups/linux-network-lab
mkdir -p "$folder"
archive="$folder/server-$(date +%Y%m%d-%H%M%S)-$$.tar.gz"

tar -czf "$archive" -C /etc netplan dnsmasq.conf dnsmasq.d \
    nftables.conf sysctl.d/90-lab-router.conf

echo "Zapisano $archive"
