#!/usr/bin/env bash
server=192.168.50.1
interface=enp0s8

echo "1. Sprawdzam interfejs"
ip -4 addr show dev "$interface" || exit 1

echo "2. Sprawdzam połączenie z serwerem"
ping -I "$interface" -c 4 -W 2 "$server" || exit 1

echo "3. Sprawdzam adres nazwy server.lab.test"
address=$(getent ahostsv4 server.lab.test | awk 'NR == 1 {print $1}')
if [ "$address" != "$server" ]; then
    echo "FAIL — oczekiwano $server, otrzymano ${address:-brak adresu}"
    exit 1
fi

echo "4. Sprawdzam bramę domyślną"
route=$(ip -4 route show default)
if [[ "$route " != "default via $server dev $interface "* ]]; then
    echo "FAIL — nieoczekiwana trasa $route"
    exit 1
fi

echo "PASS — sieć lokalna działa"
