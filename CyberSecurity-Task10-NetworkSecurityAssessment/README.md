# Task 10 - Full Network Security Assessment

## Overview

This project documents a structured network security assessment conducted within my authorized Oracle VirtualBox cybersecurity lab.

The assessment brought together network reconnaissance with Nmap, network traffic analysis with Wireshark, firewall-aware testing, and web security assessment with Nikto.

The detailed technical assessment is available in:

```text
network_security_assessment.md
```

## Assessment Objective

The objective was to assess the network-accessible security posture of an Ubuntu Server target within a controlled virtual lab.

The assessment focused on:

- Network reconnaissance and service identification
- Service and version detection
- Operating-system fingerprinting
- Network traffic capture and protocol analysis
- HTTP, DNS, and ARP analysis
- Authorized web security assessment
- Security finding validation
- Risk assessment
- Remediation planning

## Scope and Authorization

| Item | Details |
|---|---|
| Assessment Environment | Local Oracle VirtualBox lab |
| Assessment Network | 192.168.56.0/24 |
| Virtual Network | OIBSIP-Lab |
| Target Range in Scope | 192.168.56.20/32 |
| Assessment Workstation | Kali Linux 2025.3 |
| Workstation IP | 192.168.56.10 |
| Primary Assessment Target | Ubuntu Server 26.04.1 LTS |
| Target IP | 192.168.56.20 |
| Services in Scope | Network-accessible services on the Ubuntu target and an authorized temporary HTTP service |
| Testing Date | December 11, 2026 |
| Primary Testing Window | 09:26 GMT - 10:59 GMT |

The assessment was intentionally limited to the defined target range, `192.168.56.20/32`. Other systems or addresses on the broader OIBSIP-Lab network were outside the active scan target.

All systems assessed during this project were part of my personally controlled virtual lab and were authorized for security testing.

External systems, production systems, destructive testing, denial-of-service testing, and devices outside the defined lab scope were excluded.

## Tools

### Nmap

Nmap was used for network reconnaissance, service and version detection, and operating-system fingerprinting.

### Wireshark

Wireshark was used to capture and analyze authorized network traffic, including HTTP, DNS, ARP, TCP, SSH, and ICMP traffic.

### Nikto

Nikto was used to assess an authorized temporary HTTP service created on the Ubuntu target.

### UFW

The Ubuntu target's existing UFW configuration formed part of the target's security posture.

A temporary firewall rule was added when necessary to permit the authorized Kali workstation to access the temporary HTTP assessment service on TCP port 8080. The temporary rule was removed after testing.

## Assessment Methodology

The assessment followed this process:

1. Defined the assessment scope and authorization.
2. Verified connectivity between Kali and Ubuntu.
3. Performed fresh Nmap reconnaissance against the defined Ubuntu target.
4. Recorded the discovered host, open port, service, and version information.
5. Attempted operating-system fingerprinting.
6. Captured more than five minutes of network traffic with Wireshark.
7. Generated and analyzed authorized ARP, TCP, SSH, ICMP, and HTTP traffic.
8. Performed a separate authorized DNS capture on Kali's NAT interface.
9. Created a temporary HTTP service on the Ubuntu target.
10. Performed an authorized Nikto web assessment.
11. Validated security observations before treating them as findings.
12. Created a findings register and remediation roadmap.
13. Removed temporary assessment services and firewall exceptions after testing.
14. Performed a later focused Nikto retry to strengthen the web-assessment evidence.
15. Documented the results, limitations, and remediation recommendations.

# Phase 1 - Network Reconnaissance

The primary assessment scan was:

```bash
sudo nmap -sV -O 192.168.56.20 -oN nmap_results.txt
```

## Discovered Hosts

One active host was assessed within the defined target range:

| Host | Status | Open Port | Identified Service |
|---|---|---|---|
| 192.168.56.20 | Up | 22/tcp | OpenSSH 10.2p1 Ubuntu 2ubuntu3.8 |

The assessment was intentionally limited to `192.168.56.20/32`; no broader subnet discovery scan was performed.

## Reconnaissance Results

Nmap identified one open TCP service:

```text
22/tcp open ssh OpenSSH 10.2p1 Ubuntu 2ubuntu3.8
```

The remaining 999 default TCP ports scanned were reported as:

```text
filtered
```

The reconnaissance therefore showed a relatively limited network-accessible service surface from the Kali assessment workstation.

The complete reconnaissance output is stored in:

```text
nmap_results.txt
```

Supporting evidence:

```text
screenshots/nmap-reconnaissance.png
```

## Operating-System Detection

Nmap did not produce an exact operating-system match.

The tool reported:

```text
Warning: OSScan results may be unreliable because we could not find at least 1 open and 1 closed port
```

and:

```text
No exact OS matches for host (test conditions non-ideal).
```

Its highest aggressive guess was Linux 4.15–5.19 at 91%, but this was treated as an estimate rather than a confirmed operating-system identification.

# Phase 2 - Network Traffic Analysis

The main Wireshark capture exceeded five minutes and was performed on Kali's `eth1` OIBSIP-Lab interface.

The main capture is stored as:

```text
wireshark_capture.pcap
```

The capture contained more than 5,000 packets and included traffic such as:

- ARP
- ICMP
- TCP
- SSH
- HTTP

An overview is documented in:

```text
screenshots/wireshark-capture.png
```

## ARP Analysis

ARP traffic showed Kali resolving the Ubuntu target's IPv4 address.

The capture contained:

```text
Who has 192.168.56.20? Tell 192.168.56.10
```

followed by a response identifying the Ubuntu target's virtual MAC address:

```text
192.168.56.20 is at 08:00:27:0b:45:20
```

Supporting evidence:

```text
screenshots/arp-analysis.png
```

## HTTP Analysis

A temporary HTTP service was created on the authorized Ubuntu target on TCP port 8080.

Wireshark captured requests including:

```text
GET / HTTP/1.1
```

followed by successful responses:

```text
HTTP/1.0 200 OK
```

Supporting evidence:

```text
screenshots/http-analysis.png
```

### Unencrypted Data Observation

The HTTP requests and responses were transmitted without TLS encryption and were therefore visible in the packet capture.

The captured HTTP content consisted only of the deliberately created Task 10 test page.

No passwords, authentication tokens, personal information, or other sensitive data were transmitted or observed during the capture.

Although no sensitive information was present in this controlled test, the visibility of the HTTP communication demonstrates why HTTPS should be used when transmitting information that requires confidentiality or integrity protection.

## DNS Analysis

Kali's normal DNS resolution traffic followed its NAT interface rather than the isolated OIBSIP-Lab interface.

A separate authorized DNS capture was therefore performed and saved as:

```text
task10_dns_capture.pcapng
```

A lookup for:

```text
example.com
```

produced:

- An A query
- An A response
- An AAAA query
- An AAAA response

Supporting evidence:

```text
screenshots/dns-analysis.png
```

# Phase 3 - Web Security Assessment

A temporary Python HTTP service was created on the authorized Ubuntu target at:

```text
http://192.168.56.20:8080/
```

## Original Nikto Attempt

The initial broad Nikto assessment produced useful observations but ran for approximately 42 minutes without completing.

Rather than presenting that attempt as a completed scan, it was documented as incomplete.

## Focused Nikto Retry

A later focused retry was performed against the same authorized temporary HTTP service.

The scan was configured with a defined maximum duration and completed its run in approximately 94 seconds.

The terminal summary reported:

```text
3 item(s) reported on remote host
1 host(s) tested
```

The terminal also reported four errors during the run. These errors are retained as a limitation of the automated scan rather than being ignored.

The completed retry is used as the primary web-assessment evidence.

Primary saved output:

```text
nikto_results_complete.txt
```

Primary screenshot:

```text
screenshots/nikto-results-complete.png
```

## Nikto Observations

The completed saved output contained three observations:

### Observation 1 - Missing Anti-Framing Header

Nikto reported:

```text
The anti-clickjacking X-Frame-Options header is not present.
```

### Observation 2 - Missing X-Content-Type-Options

Nikto reported:

```text
The X-Content-Type-Options header is not set.
```

### Observation 3 - SimpleHTTP Version Message

Nikto reported:

```text
SimpleHTTP/0.6 appears to be outdated (current is at least 1.2)
```

The server header observed during testing was:

```text
SimpleHTTP/0.6 Python/3.14.4
```

This third message was not promoted to a validated vulnerability.

The `SimpleHTTP/0.6` token is part of the server-identification string returned by the temporary Python HTTP service, while the same header separately identified the Python runtime as `3.14.4`.

The scanner observation was therefore retained as an automated-tool observation requiring context rather than being treated as proof that the underlying Python runtime was an obsolete vulnerable version.

# Validated Findings

## F-001 - Missing Anti-Framing Response Protection

**Severity:** Low

**Affected Asset:** `192.168.56.20:8080`

Nikto reported that the HTTP service did not return the `X-Frame-Options` response header.

For a production application, an appropriate anti-framing policy should be implemented. A suitable Content Security Policy using `frame-ancestors` should be considered, with `X-Frame-Options` retained where compatibility requirements justify it.

## F-002 - Missing X-Content-Type-Options Header

**Severity:** Low

**Affected Asset:** `192.168.56.20:8080`

Nikto reported that the HTTP service did not return the `X-Content-Type-Options` response header.

For a production service, configure:

```text
X-Content-Type-Options: nosniff
```

# Findings Register

| Finding ID | Description | Severity | Affected Asset | Recommended Fix |
|---|---|---|---|---|
| F-001 | Missing anti-framing response protection | Low | 192.168.56.20:8080 | Implement an appropriate anti-framing policy |
| F-002 | Missing `X-Content-Type-Options` response header | Low | 192.168.56.20:8080 | Set `X-Content-Type-Options: nosniff` |

Among the observations identified and validated during the completed testing, no Critical, High, or Medium severity findings were identified.

The automated web assessment reported errors, and the assessment had the documented scope and methodological limitations described below. Therefore, this result should not be interpreted as proof that no additional security issues existed.

# Security-Posture Observations

The following observations were relevant but were not treated as confirmed vulnerabilities:

- SSH on TCP port 22 was the only open service identified during the initial Nmap assessment.
- The other 999 default TCP ports scanned were reported as filtered.
- Nmap's OS fingerprinting did not produce an exact match.
- No unencrypted sensitive information was observed in the HTTP capture.
- The temporary HTTP service used plaintext HTTP because it was intentionally created for controlled testing.
- Nikto's `SimpleHTTP/0.6` version message was retained as a scanner observation requiring context rather than treated as a confirmed vulnerability.
- A production service carrying information requiring confidentiality or integrity protection should use HTTPS.

# Remediation Roadmap

| Priority | Finding / Observation | Recommended Action | Effort |
|---|---|---|---|
| 1 | F-002: Missing `X-Content-Type-Options` | Add `X-Content-Type-Options: nosniff` | Easy |
| 2 | F-001: Missing anti-framing protection | Configure an appropriate anti-framing policy | Easy |
| 3 | Plaintext HTTP deployment risk | Use HTTPS/TLS for real deployments | Medium |
| 4 | Network service exposure | Continue restricting unnecessary inbound access using host firewall controls | Easy |

# Assessment Limitations

The assessment was conducted against a deliberately configured virtual lab target rather than a production environment.

The HTTP service assessed by Nikto was a temporary Python HTTP server created specifically for authorized testing.

The initial broad Nikto attempt did not complete.

A later focused Nikto retry completed its configured run and produced the primary saved evidence, but its terminal summary reported four errors. Those errors limit how conclusively the automated assessment can be interpreted.

Nmap's OS-detection results were limited by non-ideal fingerprinting conditions.

Normal DNS resolution occurred through Kali's NAT interface, requiring a separate authorized DNS capture.

The active Nmap assessment target was deliberately limited to `192.168.56.20/32`; this project did not perform broad discovery scanning across the full `192.168.56.0/24` lab network.

# Cleanup

After testing:

- The temporary Python HTTP service was stopped.
- Temporary UFW access permitting Kali to TCP port 8080 was removed.
- The Ubuntu target was returned to its intended firewall posture after assessment activity.

# Detailed Technical Report

The full methodology, evidence analysis, findings, limitations, and remediation recommendations are documented in:

```text
network_security_assessment.md
```

# Evidence Files

```text
CyberSecurity-Task10-NetworkSecurityAssessment/
├── README.md
├── network_security_assessment.md
├── nmap_results.txt
├── nikto_results.txt
├── nikto_results_complete.txt
├── wireshark_capture.pcap
├── task10_dns_capture.pcapng
└── screenshots/
    ├── nmap-reconnaissance.png
    ├── wireshark-capture.png
    ├── arp-analysis.png
    ├── http-analysis.png
    ├── dns-analysis.png
    ├── nikto-results.png
    └── nikto-results-complete.png
```

The original Nikto evidence is retained for transparency, while `nikto_results_complete.txt` and `nikto-results-complete.png` are the primary evidence for the completed focused retry.

# Key Takeaways

This project brought together multiple security-analysis techniques within one structured assessment.

The Nmap phase reinforced the importance of distinguishing confirmed service information from uncertain operating-system fingerprinting.

Wireshark demonstrated how network behavior can be examined across multiple protocols and interfaces, while the DNS capture reinforced the importance of selecting the correct capture interface.

The Nikto phase reinforced another important lesson: automated scanner output requires analyst judgment. A scanner message is not automatically a validated vulnerability, and scanner errors or incomplete attempts should be documented rather than hidden.

Overall, the assessment strengthened my understanding of how reconnaissance, traffic analysis, web assessment, evidence validation, risk communication, and remediation planning fit together in a practical security-assessment workflow.

# Status

**Completed**