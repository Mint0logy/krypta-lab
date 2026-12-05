#!/system/bin/sh
# Block inbound SSH on the S10 Wi-Fi interfaces. Administration uses Bluetooth PAN.
# Magisk service.d; tested on this lab device, not intended as a generic firewall script.
while [ "$(getprop sys.boot_completed)" != "1" ]; do
  sleep 2
done
sleep 20
for tool in /system/bin/iptables /system/bin/ip6tables; do
  for iface in wlan0 wlan1; do
    "$tool" -C INPUT -i "$iface" -p tcp --dport 22 -j DROP 2>/dev/null ||       "$tool" -I INPUT 1 -i "$iface" -p tcp --dport 22 -j DROP
  done
done
