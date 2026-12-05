# Android firewall script

[`android/krypta-ssh-wifi.sh`](android/krypta-ssh-wifi.sh) is a copy of the logic used on the S10. Magisk runs it after boot; it adds missing TCP/22 DROP rules for `wlan0` and `wlan1`, in IPv4 and IPv6. Running it twice doesn't create duplicate rules.

This is **device-specific**. It assumes management SSH is reachable over Bluetooth PAN and that USB/ADB is available for recovery. Review the interface names and current rules before installing it on anything else. Don't run it just because it's in the repo.

The script doesn't prevent Android from rebuilding its firewall later, and it won't stop someone who already controls root.

To inspect rules on the phone:

```sh
/system/bin/iptables -L INPUT -n -v --line-numbers
/system/bin/ip6tables -L INPUT -n -v --line-numbers
```

To disable future Magisk runs, remove the executable bit from `/data/adb/service.d/krypta-ssh-wifi.sh` (using root). That does **not** remove any rules already loaded. To remove an individual rule, use `iptables -D INPUT` (or `ip6tables`) with the matching interface and port parameters, after verifying the current rule set.

See [Study 00](../studies/00-platform-baseline.md) for what was actually tested.
