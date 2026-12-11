# Network Security Assessment Report

## Executive Summary

This report presents the results of a structured network security assessment conducted within an authorized virtual cybersecurity lab.

The assessment examined one Ubuntu Server target using a Kali Linux security workstation. The purpose was to evaluate the target's externally visible network services, observe network communications, perform an authorized assessment of a temporary web service, identify security-relevant findings, and develop practical remediation recommendations.

The active assessment target was `192.168.56.20/32` on the broader `192.168.56.0/24` OIBSIP-Lab network.

The assessment used Nmap for network reconnaissance, Wireshark for network traffic analysis, and Nikto for web security assessment.

Network reconnaissance showed a limited externally visible service surface. SSH on TCP port 22 was the only open service identified among the default TCP ports scanned by Nmap. The remaining 999 scanned TCP ports were reported as filtered. The SSH service was identified as OpenSSH 10.2p1 Ubuntu 2ubuntu3.8.

Nmap also attempted operating-system fingerprinting. However, Nmap reported that the test conditions were non-ideal because it could not identify at least one open and one closed port. No exact operating-system match was therefore claimed.

Network traffic analysis was performed using Wireshark. The main capture exceeded five minutes and contained ARP, ICMP, TCP, SSH, and HTTP traffic. A separate authorized capture was used for DNS traffic because Kali's normal DNS resolution followed its NAT interface rather than the isolated lab interface.

ARP analysis demonstrated normal IPv4-to-MAC address resolution between the two lab systems. HTTP analysis showed successful requests and responses to an authorized temporary HTTP service. The HTTP traffic was visible because the test service did not use TLS, but no passwords, authentication tokens, personal information, or other sensitive data were transmitted or observed.

The web-assessment phase used a temporary Python HTTP service on TCP port 8080. An initial broad Nikto attempt produced useful observations but did not complete. A later focused retry completed its configured run in approximately 94 seconds and produced the primary web-assessment evidence. Its terminal summary reported three items and four errors.

Two of the Nikto observations were validated as Low severity web configuration findings: missing anti-framing response protection and a missing `X-Content-Type-Options` response header.

Nikto also reported that `SimpleHTTP/0.6` appeared outdated. Because the observed server header was `SimpleHTTP/0.6 Python/3.14.4`, this message was retained as a scanner observation requiring contextual interpretation rather than promoted to a validated vulnerability.

Among the observations identified and validated during the completed testing, no Critical, High, or Medium severity findings were identified. The scanner errors and other documented assessment limitations mean this should not be interpreted as proof that no additional issues existed.

The primary remediation recommendations are to configure appropriate HTTP security response headers for production web applications, use HTTPS instead of plaintext HTTP where confidentiality or integrity is required, continue maintaining restrictive firewall controls, and minimize unnecessary network service exposure.

Overall, the assessment demonstrated the importance of combining automated tools with analyst judgment. Tool output was evaluated in context, uncertainty was documented, and only evidence-supported observations were promoted to security findings.

---

# 1. Assessment Scope and Authorization

## Assessment Environment

Local Oracle VirtualBox cybersecurity lab.

## Assessment Network

```text
192.168.56.0/24
```

VirtualBox internal network:

```text
OIBSIP-Lab
```

## Target Range in Scope

```text
192.168.56.20/32
```

## Primary Assessment Target

```text
Ubuntu Server 26.04.1 LTS
192.168.56.20
```

## Assessment Workstation

```text
Kali Linux 2025.3
192.168.56.10
```

## Services in Scope

The assessment included network-accessible TCP/IP services discovered on the Ubuntu target.

An authorized temporary HTTP service on TCP port 8080 was also brought into scope for network-traffic and web security assessment.

## Activities in Scope

- Network reconnaissance
- Service and version identification
- Operating-system fingerprinting
- Authorized packet capture
- HTTP traffic analysis
- DNS traffic analysis
- ARP analysis
- Authorized web security assessment
- Security finding validation
- Remediation analysis

## Activities Out of Scope

- External or public systems
- Production systems
- Other hosts or addresses outside the defined target range
- Destructive testing
- Denial-of-service testing
- Unauthorized vulnerability testing

## Primary Testing Window

```text
December 11, 2026
09:26 GMT - 10:59 GMT
```

A later focused Nikto retry was conducted on the same date to strengthen the web-assessment evidence.

## Authorization

All systems assessed during this project were part of my personally controlled virtual lab and were authorized for security testing.

---

# 2. Assessment Environment

The primary assessment used two virtual machines hosted in Oracle VirtualBox.

| System | Role | Lab IP Address |
|---|---|---|
| Kali Linux 2025.3 | Security assessment workstation | 192.168.56.10 |
| Ubuntu Server 26.04.1 LTS | Assessment target | 192.168.56.20 |

The systems communicated through the isolated VirtualBox internal network:

```text
OIBSIP-Lab
```

Kali was used for Nmap scanning, Wireshark packet analysis, Nikto assessment, and authorized remote administration of the Ubuntu target.

---

# 3. Assessment Methodology

The assessment followed these phases:

1. Scope definition and authorization
2. Connectivity validation
3. Network reconnaissance with Nmap
4. Network traffic capture and protocol analysis with Wireshark
5. Authorized temporary HTTP service testing
6. Web security assessment with Nikto
7. Finding validation
8. Risk assessment
9. Remediation planning
10. Technical reporting
11. Focused Nikto revalidation to strengthen the web-assessment evidence

Only observations supported by collected evidence were treated as validated security findings.

Automated tool output was not automatically interpreted as proof of a vulnerability.

---

# 4. Phase 1 - Network Reconnaissance

## 4.1 Tool

Nmap 7.95 was used for network reconnaissance.

## 4.2 Command

```bash
sudo nmap -sV -O 192.168.56.20 -oN nmap_results.txt
```

## 4.3 Discovered Hosts

One active host was assessed within the defined target range:

| Host | Status | Open Port | Identified Service |
|---|---|---|---|
| 192.168.56.20 | Up | 22/tcp | OpenSSH 10.2p1 Ubuntu 2ubuntu3.8 |

The assessment was intentionally limited to `192.168.56.20/32`. No broad discovery scan of the full `192.168.56.0/24` network was performed.

## 4.4 Port and Service Results

Nmap identified:

```text
PORT   STATE SERVICE VERSION
22/tcp open  ssh     OpenSSH 10.2p1 Ubuntu 2ubuntu3.8 (Ubuntu Linux; protocol 2.0)
```

Nmap also reported:

```text
Not shown: 999 filtered tcp ports (no-response)
```

SSH on TCP port 22 was therefore the only open service identified among the default TCP ports scanned.

The remaining 999 scanned TCP ports were reported as filtered.

This showed a relatively limited network-accessible service surface from the Kali assessment workstation.

## 4.5 Operating-System Detection

Nmap did not identify an exact operating-system match.

The scan reported:

```text
Warning: OSScan results may be unreliable because we could not find at least 1 open and 1 closed port
```

and:

```text
No exact OS matches for host (test conditions non-ideal).
```

The highest aggressive OS guess was:

```text
Linux 4.15 - 5.19 (91%)
```

Because Nmap explicitly identified the fingerprinting conditions as non-ideal, this result was treated as an estimate rather than confirmed operating-system identification.

Service detection separately returned Linux/Ubuntu-related information through the observed SSH service.

## 4.6 Reconnaissance Observation

Only the required SSH service was openly accessible during the initial assessment scan.

The presence of SSH was not treated as evidence of a vulnerability.

Supporting evidence:

```text
nmap_results.txt
screenshots/nmap-reconnaissance.png
```

![Nmap reconnaissance showing the Ubuntu target, open SSH service, filtered ports, and OS detection results](screenshots/nmap-reconnaissance.png)

---

# 5. Phase 2 - Network Traffic Analysis

## 5.1 Tool

Wireshark was used to capture and analyze authorized network traffic.

## 5.2 Main Capture

The main packet capture exceeded five minutes and was performed on Kali's `eth1` interface.

It was saved as:

```text
wireshark_capture.pcap
```

The capture contained more than 5,000 packets and included traffic such as:

- ARP
- ICMP
- TCP
- SSH
- HTTP

Supporting evidence:

```text
screenshots/wireshark-capture.png
```

![Wireshark overview of the five-plus-minute network traffic capture on the OIBSIP lab network](screenshots/wireshark-capture.png)

## 5.3 ARP Analysis

ARP traffic was analyzed using:

```text
arp
```

The capture showed Kali resolving the Ubuntu target's IPv4 address.

The request included:

```text
Who has 192.168.56.20? Tell 192.168.56.10
```

The corresponding response identified the Ubuntu target's virtual MAC address:

```text
192.168.56.20 is at 08:00:27:0b:45:20
```

This demonstrated normal IPv4-to-MAC address resolution between the systems on the local virtual network.

Supporting evidence:

```text
screenshots/arp-analysis.png
```

![Wireshark ARP analysis showing the request for the Ubuntu target MAC address and the corresponding ARP reply](screenshots/arp-analysis.png)

## 5.4 HTTP Analysis

An authorized temporary HTTP server was started on the Ubuntu target on TCP port 8080.

Access was temporarily permitted from the Kali assessment workstation through the Ubuntu firewall.

Kali generated HTTP requests to:

```text
http://192.168.56.20:8080/
```

Wireshark analysis using:

```text
http
```

showed:

```text
GET / HTTP/1.1
```

followed by:

```text
HTTP/1.0 200 OK
```

Supporting evidence:

```text
screenshots/http-analysis.png
```

![Wireshark HTTP request and response analysis](screenshots/http-analysis.png)

### Unencrypted Data Observation

The HTTP requests and responses were transmitted without TLS encryption and were visible in the packet capture.

The captured HTTP content consisted only of the deliberately created Task 10 test page.

No passwords, authentication tokens, personal information, or other sensitive data were transmitted or observed during the HTTP capture.

Although no sensitive data was present in this controlled test, the visibility of plaintext HTTP communication demonstrates why HTTPS should be used when transmitting information that requires confidentiality or integrity protection.

## 5.5 DNS Analysis

The isolated OIBSIP-Lab interface did not carry Kali's normal DNS resolution traffic.

A separate authorized capture was therefore performed on Kali's NAT interface and saved as:

```text
task10_dns_capture.pcapng
```

A DNS lookup for:

```text
example.com
```

generated:

- An A query
- An A response
- An AAAA query
- An AAAA response

The A records provided IPv4 resolution information, while the AAAA records provided IPv6 resolution information.

Supporting evidence:

```text
screenshots/dns-analysis.png
```

![Wireshark DNS A and AAAA query and response analysis](screenshots/dns-analysis.png)

## 5.6 Overall Traffic Observation

The traffic analysis demonstrated normal communication across multiple network layers.

ARP resolved the target's local IPv4 address to its MAC address.

TCP supported transport-layer communication.

SSH provided encrypted remote administration.

HTTP demonstrated application-layer communication with the temporary test server.

DNS demonstrated domain-name resolution through Kali's NAT interface.

No unencrypted sensitive data was observed during the authorized capture.

---

# 6. Phase 3 - Web Security Assessment

## 6.1 Authorized Web Service

A temporary Python HTTP service was created on the Ubuntu target for the web-assessment phase.

The service was available at:

```text
http://192.168.56.20:8080/
```

## 6.2 Tool

Nikto 2.5.0 was used for the web security assessment.

## 6.3 Initial Broad Attempt

An initial Nikto scan was performed against the authorized temporary service.

The scan produced relevant observations but continued for approximately 42 minutes without completing.

It was manually stopped.

The original evidence was retained rather than discarded, but this attempt is treated as incomplete.

Original evidence:

```text
nikto_results.txt
screenshots/nikto-results.png
```

![Original Nikto assessment attempt](screenshots/nikto-results.png)

## 6.4 Focused Nikto Retry

A later focused Nikto retry was performed against the same authorized target with a defined maximum duration.

The completed retry provided the primary web-assessment evidence.

Primary evidence:

```text
nikto_results_complete.txt
screenshots/nikto-results-complete.png
```

The terminal summary showed that the run ended after approximately 94 seconds and reported:

```text
3 item(s) reported on remote host
1 host(s) tested
```

The terminal summary also reported four errors.

Those errors are documented as an assessment limitation rather than being ignored.

![Completed focused Nikto assessment](screenshots/nikto-results-complete.png)

## 6.5 Nikto Observations

The saved completed output contained three observations.

### Observation 1 - Missing X-Frame-Options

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

The observed server header was:

```text
SimpleHTTP/0.6 Python/3.14.4
```

This scanner message was not promoted to a validated vulnerability.

The `SimpleHTTP/0.6` token forms part of the server-identification string exposed by the temporary Python HTTP service, while the same header separately identified the Python runtime as `3.14.4`.

The scanner result was therefore documented as an observation requiring contextual interpretation rather than proof that the Python runtime itself was an obsolete vulnerable version.

---

# 7. Validated Security Findings

## F-001 - Missing Anti-Framing Response Protection

**Severity:** Low

**Affected Asset:**

```text
192.168.56.20:8080
```

### Description

Nikto reported that the HTTP response did not include the `X-Frame-Options` response header.

### Security Significance

Anti-framing protections can reduce the risk of a web page being embedded within another page in ways that may facilitate clickjacking-style attacks.

The finding was assessed as Low severity because the affected service was an intentionally simple temporary HTTP server in an isolated lab.

### Recommended Fix

For a production web application, configure an appropriate anti-framing policy.

A suitable Content Security Policy using the `frame-ancestors` directive should be considered, with `X-Frame-Options` retained where compatibility requirements justify it.

---

## F-002 - Missing X-Content-Type-Options Header

**Severity:** Low

**Affected Asset:**

```text
192.168.56.20:8080
```

### Description

Nikto reported that the HTTP response did not include:

```text
X-Content-Type-Options
```

### Security Significance

The absence of this header may permit browser MIME-type interpretation beyond the declared content type.

The finding was classified as Low severity within the context of the intentionally simple lab service.

### Recommended Fix

For a production web service, configure:

```text
X-Content-Type-Options: nosniff
```

---

# 8. Findings Register

| Finding ID | Description | Severity | Affected Asset | Recommended Fix |
|---|---|---|---|---|
| F-001 | Missing anti-framing response protection | Low | 192.168.56.20:8080 | Implement an appropriate anti-framing policy |
| F-002 | Missing `X-Content-Type-Options` response header | Low | 192.168.56.20:8080 | Set `X-Content-Type-Options: nosniff` |

Among the observations identified and validated during the completed testing, no Critical, High, or Medium severity findings were identified.

The focused Nikto run reported errors, and the assessment had the documented scope and methodological limitations described below. This statement should therefore not be interpreted as proof that no additional security issues existed.

---

# 9. Security-Posture Observations

The following observations were relevant but were not classified as validated vulnerabilities.

## 9.1 Limited Exposed Service Surface

SSH on TCP port 22 was the only open service identified during the Nmap assessment.

The other 999 default TCP ports scanned were reported as filtered.

## 9.2 Operating-System Fingerprinting Uncertainty

Nmap did not produce an exact operating-system match and explicitly warned that the test conditions were non-ideal.

The aggressive Linux OS guess was therefore not presented as a confirmed identification.

## 9.3 Plaintext HTTP Test Service

The assessment used a temporary plaintext HTTP service intentionally created for authorized testing.

No sensitive data was transmitted during the controlled test.

For a real service carrying information requiring confidentiality or integrity protection, HTTPS should be used instead of plaintext HTTP.

## 9.4 Nikto Version-String Observation

Nikto reported that `SimpleHTTP/0.6` appeared outdated.

Because the observed header separately identified the Python runtime as `Python/3.14.4`, the message was retained as an automated-tool observation requiring contextual analysis rather than treated as a validated vulnerability.

---

# 10. Remediation Roadmap

| Priority | Finding / Observation | Recommended Action | Effort |
|---|---|---|---|
| 1 | F-002: Missing `X-Content-Type-Options` | Add `X-Content-Type-Options: nosniff` | Easy |
| 2 | F-001: Missing anti-framing protection | Configure an appropriate anti-framing policy | Easy |
| 3 | Plaintext HTTP deployment risk | Use HTTPS/TLS for real deployments | Medium |
| 4 | Network service exposure | Continue restricting unnecessary inbound access using host firewall controls | Easy |

## Immediate Priorities

For a production deployment:

1. Configure appropriate HTTP security response headers.
2. Enable HTTPS/TLS.
3. Maintain restrictive inbound firewall rules.
4. Limit administrative services to authorized hosts and users.

## Medium-Term Improvements

- Periodically review externally accessible services.
- Maintain operating-system and service updates.
- Review firewall rules for continued administrative need.
- Incorporate application-specific security testing where appropriate.

---

# 11. Assessment Limitations

## Lab Environment

The assessment target was a deliberately configured virtual lab system rather than a production server.

## Defined Target Scope

The active assessment target was deliberately limited to:

```text
192.168.56.20/32
```

No broad discovery scan was performed across the complete `192.168.56.0/24` lab network.

## Temporary Web Service

The HTTP service assessed with Nikto was a simple Python HTTP server created specifically for authorized testing.

It does not represent the complexity of a production web application.

## Nikto Assessment

The initial broad Nikto attempt did not complete and is retained only as supporting historical evidence.

The later focused retry completed its configured run and produced the primary saved evidence, but the terminal summary reported four errors.

These errors limit how conclusively the automated web assessment can be interpreted.

## Operating-System Detection

Nmap explicitly reported non-ideal conditions for operating-system fingerprinting because it did not identify both an open and a closed port.

No exact operating-system fingerprint was therefore claimed.

## DNS Capture

Normal Kali DNS resolution occurred through Kali's NAT interface rather than the isolated OIBSIP-Lab interface.

DNS traffic was therefore documented using a separate authorized supplementary capture.

---

# 12. Cleanup

After completing the technical assessment:

- The temporary Python HTTP server was stopped.
- Temporary UFW access permitting Kali to TCP port 8080 was removed.
- The Ubuntu target was returned to its intended firewall posture.

The temporary HTTP service and UFW access were later restored only for the authorized focused Nikto retry and were again intended only for that controlled assessment activity.

---

# 13. Conclusion

The assessment demonstrated a structured security-review workflow combining network reconnaissance, packet analysis, web assessment, evidence validation, and remediation planning.

The reconnaissance phase identified a limited network-accessible service surface, with SSH on TCP port 22 as the only open service among the default TCP ports scanned. The remaining 999 ports were reported as filtered.

The traffic-analysis phase demonstrated normal ARP, HTTP, DNS, TCP, SSH, and ICMP communication within the authorized environment. No passwords, authentication tokens, personal information, or other unencrypted sensitive data were observed during the controlled HTTP test.

The web-assessment phase produced two validated Low severity security-header findings.

A third Nikto message concerning `SimpleHTTP/0.6` was retained as a contextual scanner observation rather than promoted to a vulnerability without sufficient supporting evidence.

Among the observations identified and validated during the completed testing, no Critical, High, or Medium severity findings were identified. Because the assessment was limited in scope and the focused Nikto retry reported errors, this conclusion should not be interpreted as proof that no additional security issues existed.

The exercise reinforced the importance of documenting assessment limitations. Nmap's OS detection was performed under non-ideal conditions, the initial Nikto scan did not complete, and the later focused run reported errors. These limitations were recorded rather than concealed.

The primary remediation priorities are implementing appropriate HTTP response security headers, using HTTPS for real web deployments, maintaining restrictive host firewall controls, and minimizing unnecessary network exposure.

Overall, the assessment strengthened my understanding of how reconnaissance, packet analysis, web assessment, evidence validation, risk communication, and remediation planning work together in a practical security assessment.

---

# 14. Evidence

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

The original Nikto evidence is retained for transparency. The completed retry files are treated as the primary web-assessment evidence.

# Assessment Status

**Completed**