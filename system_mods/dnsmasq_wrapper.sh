#!/system/bin/sh
exec /system/bin/dnsmasq.bin --bind-interfaces --stop-dns-rebind --bogus-priv --address=/hoshikuzu.lan/192.168.100.1 --cache-size=1000 --dns-forward-max=150 "$@"
