# OIBSIP - Security Analyst Internship

This repository documents my hands-on cybersecurity work completed as part of the Oasis Infobyte Security Analyst Internship.

## Internship Track

**Security Analyst**

## Completed Projects

| Task | Project | Focus | Status |
|---|---|---|---|
| Task 1 | Basic Network Scanning with Nmap | Network reconnaissance, service discovery, and SSH validation | Completed |
| Task 2 | Basic Firewall Configuration with UFW | Host-based firewall configuration, testing, automation, and external validation | Completed |
| Task 8 | Capture Network Traffic with Wireshark | HTTP, DNS, TCP, plaintext traffic, and handshake analysis | Completed |
| Task 10 | Full Network Security Assessment | Reconnaissance, traffic analysis, web assessment, findings, and remediation | Completed |

## Project Navigation

### Task 1 - Basic Network Scanning with Nmap

**Folder:** `CyberSecurity-Task1-NmapScanning/`

Task 1 used Nmap within an authorized VirtualBox lab to identify accessible ports and services, perform service and version detection, attempt operating-system fingerprinting, and validate the discovered SSH service.

**Key tools and technologies:**

- Nmap
- Kali Linux
- Ubuntu Server
- OpenSSH
- Oracle VirtualBox

---

### Task 2 - Basic Firewall Configuration with UFW

**Folder:** `CyberSecurity-Task2-UFWFirewall/`

Task 2 focused on configuring and testing a host-based firewall on Ubuntu Server.

SSH access was restricted to the authorized Kali workstation, selected inbound ports were denied, and the resulting network behavior was independently verified from Kali using Nmap and SSH.

A reusable Bash script was created to reproduce the firewall configuration. The script was syntax-checked, executed successfully on the Ubuntu target, and independently verified from Kali to confirm that it reproduced the intended firewall policy while preserving authorized SSH access.

**Key tools and technologies:**

- UFW
- Nmap
- Bash
- OpenSSH
- Kali Linux
- Ubuntu Server

---

### Task 8 - Capture Network Traffic with Wireshark

**Folder:** `CyberSecurity-Task8-WiresharkTrafficAnalysis/`

Task 8 focused on capturing and analyzing authorized network traffic using Wireshark.

The project examined HTTP, DNS, and TCP communication, documented a complete TCP three-way handshake, and demonstrated how deliberately generated plaintext HTTP content can be observed within a packet capture.

A separate authorized DNS capture was used because Kali's normal DNS resolution traffic followed its NAT interface rather than the isolated OIBSIP-Lab interface.

**Key tools and technologies:**

- Wireshark
- TCP/IP
- HTTP
- DNS
- Kali Linux
- Ubuntu Server

---

### Task 10 - Full Network Security Assessment

**Folder:** `CyberSecurity-Task10-NetworkSecurityAssessment/`

Task 10 brought the previous skills together in a structured network security assessment of the authorized Ubuntu lab target.

The assessment included:

- Scope definition and authorization
- Nmap reconnaissance
- Service and version detection
- Operating-system fingerprinting
- Wireshark traffic analysis
- HTTP, DNS, and ARP analysis
- Nikto web security assessment
- Security finding validation
- A findings register
- Risk assessment
- A remediation roadmap
- An executive summary
- A detailed technical assessment report

The web-assessment phase also demonstrated the importance of interpreting automated scanner output in context. Validated security findings were distinguished from scanner observations that required additional analysis.

**Detailed report:** `CyberSecurity-Task10-NetworkSecurityAssessment/network_security_assessment.md`

**Key tools and technologies:**

- Nmap
- Wireshark
- Nikto
- UFW
- Kali Linux
- Ubuntu Server
- Oracle VirtualBox

## Lab Environment

The projects were completed in a controlled Oracle VirtualBox lab environment.

```text
Kali Linux 2025.3
192.168.56.10
Security Assessment Workstation
          │
          │
          │  OIBSIP-Lab
          │  VirtualBox Internal Network
          │
          ▼
Ubuntu Server 26.04.1 LTS
192.168.56.20
Authorized Assessment Target
```

The environment used:

- A Kali Linux security assessment workstation
- An Ubuntu Server target
- An isolated VirtualBox internal network named `OIBSIP-Lab`
- Separate NAT connectivity where internet access or normal DNS resolution was required
- UFW host-based firewall controls on the Ubuntu target
- OpenSSH for authorized remote administration

## Tools and Technologies

The internship projects provided hands-on experience with:

- Nmap
- UFW
- Wireshark
- Nikto
- Bash
- OpenSSH
- Kali Linux
- Ubuntu Server
- Oracle VirtualBox
- Git
- GitHub

## Skills Demonstrated

The completed projects demonstrate practical experience in:

- Network reconnaissance
- Port scanning
- Service discovery
- Service and version detection
- Operating-system fingerprinting
- Secure remote administration
- Host-based firewall configuration
- Firewall rule verification
- Bash scripting and runtime validation
- Packet capture
- Network protocol analysis
- HTTP traffic analysis
- DNS traffic analysis
- ARP analysis
- TCP traffic analysis
- TCP three-way-handshake analysis
- Web security assessment
- Automated scanner-result interpretation
- Security finding validation
- Risk classification
- Security assessment scoping
- Technical reporting
- Remediation planning
- Git and GitHub documentation

## Repository Structure

```text
OIBSIP/
├── README.md
│
├── CyberSecurity-Task1-NmapScanning/
│   ├── README.md
│   ├── nmap_scan_results.txt
│   ├── service_version_scan.txt
│   ├── os_detection_scan.txt
│   └── screenshots/
│
├── CyberSecurity-Task2-UFWFirewall/
│   ├── README.md
│   ├── ufw_configuration.sh
│   ├── ufw_port_test.txt
│   └── screenshots/
│       ├── firewall-status-before.png
│       ├── firewall-rules-added.png
│       ├── firewall-rules.png
│       ├── blocked-traffic-test.png
│       ├── script-execution.png
│       └── post-script-verification.png
│
├── CyberSecurity-Task8-WiresharkTrafficAnalysis/
│   ├── README.md
│   ├── wireshark_capture.pcap
│   ├── wireshark_capture.pcapng
│   ├── dns_capture.pcapng
│   └── screenshots/
│
└── CyberSecurity-Task10-NetworkSecurityAssessment/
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

## Project Highlights

### Network Reconnaissance

The Nmap projects demonstrated the difference between basic port discovery, service and version detection, and operating-system fingerprinting.

The work also reinforced the importance of accurately reporting tool limitations rather than presenting uncertain results as confirmed findings.

### Firewall Configuration and Validation

The UFW project demonstrated how host-based firewall controls can reduce network exposure while preserving legitimate administrative access.

Firewall behavior was verified from a separate system rather than relying only on the local firewall configuration.

The automation script was also executed and externally validated, demonstrating the difference between checking a script for syntax and confirming that the script can actually reproduce the intended security configuration.

### Packet Analysis

The Wireshark project demonstrated how network communication appears at the packet level.

The analysis included:

- HTTP requests and responses
- DNS queries and responses
- TCP communication
- TCP connection establishment
- A complete SYN → SYN-ACK → ACK handshake
- Deliberately generated plaintext HTTP content

### Security Assessment

The final network security assessment combined reconnaissance, traffic analysis, web assessment, finding validation, risk classification, and remediation planning.

The assessment distinguished validated findings from automated scanner observations that required contextual interpretation.

The project reinforced an important security-analysis principle:

> Automated security-tool output should be evaluated in context before being treated as a confirmed vulnerability.

## Assessment Approach

The work in this repository follows several principles:

1. Define authorization and scope before testing.
2. Perform security testing only against systems and networks under my control.
3. Preserve actual outputs, packet captures, scripts, and screenshots as supporting evidence.
4. Distinguish tool observations from validated security findings.
5. Document uncertainty, scanner errors, and testing limitations.
6. Avoid claiming vulnerabilities without supporting evidence.
7. Validate security controls externally where practical.
8. Connect technical findings to practical remediation recommendations.
9. Return temporary lab configurations to their intended baseline after testing.

## Ethical Use

All scanning, packet capture, firewall testing, remote access, and web security assessment documented in this repository was performed only within systems and networks that I owned and controlled.

The techniques and tools documented here were used for educational and defensive cybersecurity purposes.

No external, public, production, or unauthorized systems were intentionally scanned, captured, or assessed.

## Completion Status

| Task | Technical Work | Documentation | GitHub |
|---|---|---|---|
| Task 1 - Nmap Network Scanning | Completed | Completed | Pushed |
| Task 2 - UFW Firewall Configuration | Completed | Completed | Pushed |
| Task 8 - Wireshark Traffic Analysis | Completed | Completed | Pushed |
| Task 10 - Network Security Assessment | Completed | Completed | Pushed |

## Internship Workflow - Remaining Steps

The technical work and GitHub documentation for the four selected Security Analyst tasks are complete.

The remaining internship workflow includes:

- Recording a screen-recorded demo for each completed practical task
- Beginning each demo with the required title information
- Posting or linking each demonstration on LinkedIn
- Tagging Oasis Infobyte
- Including `#oasisinfobyte`
- Reviewing demonstrations from at least two other interns
- Leaving substantive peer-evaluation comments
- Completing the official internship task submission process

## Repository Status

**Technical Projects: 4 of 4 Completed**

**GitHub Documentation: Completed**

**Technical Assessment Portfolio: Completed**

The repository will remain available as part of my practical cybersecurity portfolio and may be refined further as I continue developing hands-on security analysis skills.