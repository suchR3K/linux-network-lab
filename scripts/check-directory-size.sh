#!/usr/bin/env bash
set -o pipefail
limit=500
folders=()

# Każde -d dodaje jeden katalog do listy.
while getopts "t:d:h" option; do
    case "$option" in
        t) limit=$OPTARG ;;
        d) folders+=("$OPTARG") ;;
        h) echo "Użycie: bash check-directory-size.sh [-t MiB] -d katalog"; exit 0 ;;
        *) exit 2 ;;
    esac
done
shift "$((OPTIND - 1))"
if [[ $# != 0 || ${#folders[@]} == 0 || ! $limit =~ ^[0-9]{1,9}$ ]]; then
    echo "Podaj katalog przez -d oraz poprawny limit."
    exit 2
fi

result=0
for folder in "${folders[@]}"; do
    if [ ! -d "$folder" ]; then
        echo "Brak katalogu $folder"
        exit 2
    fi
    size=$(du -sm -- "$folder" | awk 'NR == 1 {print $1}') || exit 2
    echo "$folder zajmuje $size MiB"
    if [ "$size" -ge "$limit" ]; then
        echo "Osiągnięto limit $limit MiB"
        result=1
    fi
done
exit "$result"
