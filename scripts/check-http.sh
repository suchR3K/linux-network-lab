#!/usr/bin/env bash
expected=200
timeout=10

# Odczytaj opcjonalny kod HTTP i limit czasu.
while getopts "e:t:h" option; do
    case "$option" in
        e) expected=$OPTARG ;;
        t) timeout=$OPTARG ;;
        h) echo "Użycie: bash check-http.sh [-e kod] [-t sekundy] -- URL"; exit 0 ;;
        *) exit 2 ;;
    esac
done
shift "$((OPTIND - 1))"

if [[ $# != 1 || ! $1 =~ ^https?://.+ || ! $expected =~ ^[1-5][0-9]{2}$ || ! $timeout =~ ^[1-9][0-9]{0,2}$ ]]; then
    echo "Sprawdź URL, kod HTTP i czas (1–999 s)."
    exit 2
fi

# Pobierz sam kod odpowiedzi. Błąd połączenia daje wynik 1.
command -v curl >/dev/null || exit 2
code=$(curl -q -gsS --max-time "$timeout" -o /dev/null -w '%{http_code}' -- "$1") || exit 1
echo "HTTP $code (oczekiwano $expected)"
[ "$code" = "$expected" ]
