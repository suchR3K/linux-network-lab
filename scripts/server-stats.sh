#!/usr/bin/env bash
set -e

# Informacje o systemie i obciążeniu
hostname
date
uname -r
uptime

echo "CPU (ostatni wiersz pokazuje pomiar z jednej sekundy)"
vmstat 1 2

echo "Pamięć RAM i swap"
free -h

echo "Miejsce na dysku"
df -h /

echo "Pięć procesów z największym użyciem RAM"
ps -eo pid,comm,%mem --sort=-%mem | head -n 6
