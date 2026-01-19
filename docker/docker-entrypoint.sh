#!/bin/sh
# vim:sw=4:ts=4:et

set -e

if [ -z "${SS_ENTRYPOINT_QUIET_LOGS:-}" ]; then
    exec 3>&1
else
    exec 3>/dev/null
fi

if [ "$1" = "sslocal" -o "$1" = "ssserver" -o "$1" = "ssmanager" -o "$1" = "ssservice" ]; then
    if [ -f "/etc/shadowsocks-rust/config.json" ]; then
        echo >&3 "$0: Configuration complete; ready for start up"
    else
        echo >&3 "$0: No configuration files found in /etc/shadowsocks-rust, skipping configuration"
    fi
fi


ifname=""
if ls -1 /etc/wireguard/*.conf >/dev/null 2>&1; then
    ifname=$(basename "$(ls -1 /etc/wireguard/*.conf | head -1)" .conf)
fi
if [ -n "$ifname" ]; then
    echo >&3 "$0: Bringing up WireGuard interface $ifname"
    wg-quick up /etc/wireguard/$ifname.conf
else
    echo >&3 "$0: No WireGuard configuration found, skipping"
fi

exec "$@"
