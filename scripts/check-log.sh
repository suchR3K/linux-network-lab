#!/usr/bin/env bash
# Domyślnie szukaj ERROR. Opcja -p pozwala zmienić tekst.
if [ "$1" = "-h" ]; then
    echo "Użycie: bash check-log.sh [-p tekst] -- plik"
    exit 0
fi
pattern=ERROR
if [ "$1" = "-p" ]; then
    pattern=$2
    shift 2 || exit 2
fi
if [ "$1" = "--" ]; then shift; fi

if [[ $# != 1 || -z $pattern || $pattern == *$'\n'* || ! -f $1 ]]; then
    echo "Użycie: bash check-log.sh [-p tekst] -- plik"
    exit 2
fi

# grep zwraca 0 przy dopasowaniu i 1 przy braku dopasowań.
status=0
count=$(grep -aicF -- "$pattern" < "$1") || status=$?
if [ "$status" = 0 ]; then
    echo "WARN — $count matching lines"
    exit 1
elif [ "$status" = 1 ] && [ "$count" = 0 ]; then
    echo "OK — brak dopasowań"
else
    echo "Błąd odczytu pliku"
    exit 2
fi
