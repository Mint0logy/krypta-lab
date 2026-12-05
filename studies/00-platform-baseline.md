# Study 00 — Getting the S10 lab online

**Device:** Galaxy S10 (SM-G973F)  
**Tested:** 4–5 December 2026  
**Status:** Working management access; some security tests still open

I wanted to manage Kali over Bluetooth while keeping the phone's Wi-Fi available for experiments. USB/ADB stays available in case Bluetooth breaks.

## What works

- LineageOS 23.2 / Android 16, Magisk 31.1 and Kali NetHunter 2026.3 (ARM64 chroot).
- SSH runs as `lab`, accepts public keys and rejects password authentication and root login. Windows and the tablet have both connected successfully.
- Windows uses Bluetooth PAN for SSH, but ignores the default route advertised by the phone. Its Bluetooth adapter has an inbound block rule, and the SMB server binding is disabled.
- Android has IPv4 and IPv6 firewall rules dropping inbound TCP/22 on `wlan0` and `wlan1`.
- A small Magisk `service.d` script checks for those rules at boot. After one reboot, all four rules were present with no duplicates, and SSH over Bluetooth still worked.

## The iptables problem

Inside Kali, `iptables-legacy` could list Android's chains but couldn't insert a rule:

```text
iptables: No chain/target/match by that name.
```

The kernel had the TCP match, and Android had a BPF filesystem mounted. I also mounted `bpffs` inside Kali, but **the insert still failed**.

Using Android's own `/system/bin/iptables` and `/system/bin/ip6tables` through root ADB worked. The resulting rules matched the intended Wi-Fi interfaces. The exact reason the Kali binary fails hasn't been proven, so I'm leaving that question open rather than calling BPF the fix.

## Bluetooth after reboot

The PAN subnet changed on reboot, so I updated the SSH host entry. Bluetooth tethering also took several attempts to start. Android's tethering log showed:

```text
[bt-pan] ERROR Setting IPv4 address ... failed: [No such device]
```

Later the interface reported `UP, LOWER_UP`, tethering reported no current error, and SSH worked again. This looks like a transient interface/tethering problem; I haven't established its cause. There's no evidence tying it to the firewall script.

## What is not proven yet

| Item | Status |
|---|---|
| SSH key-only access | Tested from Windows and tablet |
| Wi-Fi TCP/22 DROP rules | Installed; restored after reboot |
| Wi-Fi TCP/22 actually blocked | **Not tested from a Wi-Fi client** |
| Bluetooth PAN reliability | Worked after retries; one failure recorded |
| SELinux | `Permissive` — needs investigation |
| `code-server` via SSH tunnel | Not installed/tested |
| Wi-Fi monitor mode / injection | Not tested |

A rooted device can change its own firewall. The Windows-side restrictions matter because they are enforced outside the phone. This setup is a learning lab, not a production-hardened endpoint.

## Next

Finish the local-only editor setup, test the Wi-Fi firewall from another device and document a recovery path if Bluetooth stops working. No changes to SELinux until there's a safe rollback plan.
