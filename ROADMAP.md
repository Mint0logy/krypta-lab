# Roadmap

The goal is to understand the tools, compare their results and keep useful notes from each experiment. I'll write code where it helps answer a question or removes repetitive work.

## M0 — Lab setup · In progress

The S10, remote access, network separation and development environment all belong here.

- [x] LineageOS, Magisk and Kali NetHunter running on the S10.
- [x] Key-only SSH over Bluetooth PAN; Windows-side firewall and routing controls.
- [x] Wi-Fi SSH firewall rules restored by Magisk after reboot.
- [ ] Finish the offline `code-server` setup and test SSH tunneling.
- [ ] Test TCP/22 blocking from an actual Wi-Fi client, including IPv6 where available.
- [ ] Check the effect of network changes on the rules; investigate SELinux `Permissive` safely.
- [ ] Finish a short setup diagram and recovery notes.

**Output:** [S10 setup and findings](studies/00-platform-baseline.md).

## M1 — Network traffic

Capture known traffic and look at the same packets with `tcpdump`, Wireshark/TShark and, where useful, Zeek or Suricata. Focus on DNS, TCP, TLS and what encrypted traffic still reveals. Compare results rather than writing a guide for each tool.

**Output:** a report with labeled captures, tool differences and blind spots. Useful findings can become test data for **Sentinel**.

## M2 — Wireless security

Find out what `wlan0` and `wlan1` can really do on this phone. Test monitor mode, passive capture and injection separately, then investigate beacons, probes and MAC randomization using my own devices and access point.

**Output:** a hardware/tool capability table and a short report on observable Wi-Fi metadata. No claims of support until tested.

## M3 — Web and authentication

Use an isolated test application to look at sessions, authorization, error messages, account enumeration and rate limiting. Compare manual browser inspection, ZAP/Burp and small automated tests. Fix or enable a control, then test again.

**Output:** an assessment with reproducible cases and before/after results. A small Playwright test suite is useful here if it catches regressions.

## M4 — Detection and SOC

Collect logs from lab systems. Compare a lightweight pipeline with Wazuh on a VM, then build detections for things like file changes, login failures and unusual DNS patterns. Keep benign examples in the test set too.

**Output:** detection report with test data, missed events and false positives. Deliver **Sentinel v1**: offline replay, explainable rules and tests. Start **Triage** with a basic event format.

## M5 — Exposure and vulnerabilities

Inventory a defined set of owned targets with Nmap and other available sources. Compare version identification with actual installed software; check candidate CVEs using vendor advisories, CISA KEV and EPSS. Retest after a change.

**Output:** scoped inventory, prioritized findings and one documented remediation. Deliver **Surface v1**; ambiguous CVE matches must remain marked as unverified.

## M6 — Incident response

Run a controlled exercise against a lab target. Capture the events, investigate alerts, build a timeline, choose a containment step and check what changed. Compare the outcome with the original detection coverage.

**Output:** full incident report, including what was missed. Deliver **Triage v1**: event correlation, analyst notes, timeline and export.

## What counts as finished?

Each study needs a clear question, setup, results and an explanation of what the results do *not* prove. A few useful screenshots or redacted snippets are fine; lengthy tool tutorials aren't the goal. The three projects need working code and tests before they get a `v1` label.
