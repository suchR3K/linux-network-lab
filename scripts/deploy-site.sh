#!/usr/bin/env bash
set -e
# Bez argumentów pokaż pomoc. Dopiero --apply wysyła pliki.
if [ "$#" -gt 1 ]; then exit 2; fi
case "${1:-help}" in
    help|--help|-h) echo "Użyj --dry-run (podgląd) lub --apply (wysyłka)"; exit 0 ;;
    --dry-run) mode=--dry-run ;;
    --apply) mode=--verbose ;;
    *) echo "Nieznana opcja"; exit 2 ;;
esac

cd "$(dirname "$0")/.."
if [ ! -s site/index.html ] || [ ! -s site/styles.css ]; then
    echo "Brakuje HTML lub CSS albo plik jest pusty."
    exit 2
fi

# Oba tryby wymagają dostępu SSH. Wysyłamy tylko dwa pliki.
rsync "$mode" -tcpi --chmod=F644 -e 'ssh -o ConnectTimeout=10' \
    site/index.html site/styles.css julia@192.168.50.1:/var/www/lab-portal/
