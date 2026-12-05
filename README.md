# KRYPTA-LAB

My cybersecurity home lab, built around a Samsung Galaxy S10 running LineageOS and Kali NetHunter.

I'm using it to learn how networks and security tools actually behave: capture traffic, test controls, break things in a lab, figure out why they broke, and write down what I found. Some experiments will turn into small scripts. There are plans to create 3 tools as little bigger projects.

The phone is the portable part of the lab. Windows and isolated virtual machines handle targets, log collection and anything too heavy for the S10.

## Lab setup

- **Samsung Galaxy S10 (SM-G973F):** LineageOS 23.2 (Android 16), Magisk 31.1, Kali NetHunter 2026.3 (ARM64 chroot).
- **Windows PC:** SSH client, analysis workstation and host for isolated VMs.
- **Bluetooth PAN:** management connection to the S10. USB/ADB is the fallback.
- **Wi-Fi:** reserved for experiments, separate from the management connection.

SSH uses keys, root login is disabled, and Android firewall rules block TCP/22 on `wlan0` and `wlan1`. The rules survived a reboot, but I haven't tested the block from a Wi-Fi client yet. SELinux is currently `Permissive`; that remains an open issue.

Current setup notes and the problems encountered are in [Study 00](studies/00-platform-baseline.md).

## Roadmap

| Stage | Focus | Output |
|---|---|---|
| **M0** | Get the lab ready | Documented setup and tested access controls |
| **M1** | Network traffic | Packet-analysis comparison and PCAP findings |
| **M2** | Wireless | S10 Wi-Fi capability tests and privacy findings |
| **M3** | Web security | Authentication/security test report with retests |
| **M4** | Detection | Tested detections and SIEM lab findings |
| **M5** | Vulnerabilities | Scoped asset inventory and vulnerability assessment |
| **M6** | Incident response | One complete incident walkthrough |

See [ROADMAP.md](ROADMAP.md) for what I plan to test in each stage. A study is done when there's a result worth keeping.

## Projects

These are planned, not finished products:

- **KRYPTA Sentinel:** a TypeScript tool for analyzing network and DNS events, testing detection rules and replaying saved data.
- **KRYPTA Surface:** an inventory and vulnerability-triage tool for systems I own or have permission to test.
- **KRYPTA Triage:** a small workspace for reviewing alerts, building timelines and writing incident reports.

I'll build them as the lab needs them.

## Notes

Tests stay on my own devices, isolated VMs or explicitly authorized targets.

For web tests I'll use the [OWASP Web Security Testing Guide](https://owasp.org/www-project-web-security-testing-guide/); for assessment and incident-response methodology, [NIST SP 800-115](https://csrc.nist.gov/pubs/sp/800/115/final) and [NIST SP 800-61](https://csrc.nist.gov/pubs/sp/800/61/r3/final). They're references for specific work, not a checklist of things I've already done.

*KRYPTA-OS is a separate project.*
