#!/usr/bin/env bash
set -e
# Przejdź do katalogu projektu również przy starcie z systemd.
cd "$(dirname "$0")/.."
mkdir -p logs
log=logs/connectivity.log

date >> "$log"
result=0
bash scripts/check-connectivity.sh >> "$log" 2>&1 || result=$?
echo "Kod zakończenia $result" >> "$log"

# Przekaż wynik do systemd.
exit "$result"
