# Task 1 - Basic Network Scanning with Nmap

## Objective

The objective of this task was to perform basic network reconnaissance using Nmap in an authorized virtual lab environment.

I used a Kali Linux virtual machine as the scanning system and an Ubuntu Server virtual machine as the target. The assessment focused on identifying open TCP ports and services, performing service and version detection, attempting operating system detection, and examining the security significance of the observed network exposure.

## Lab Environment

| Component | Details |
|---|---|
| Scanning Machine | Kali Linux 2025.3 |
| Target Machine | Ubuntu Server 26.04.1 LTS |
| Virtualization Platform | Oracle VirtualBox |
| Lab Network | OIBSIP-Lab |
| Network Type | VirtualBox Internal Network |
| Scanner Interface | eth1 |
| Scanner IP Address | 192.168.56.10/24 |
| Target Interface | enp0s8 |
| Target IP Address | 192.168.56.20/24 |

The Kali and Ubuntu virtual machines were connected through a dedicated VirtualBox internal network named `OIBSIP-Lab`.

Bidirectional connectivity between the two systems was verified before scanning.

## Target Authorization

All network scanning performed for this project was limited to systems within my own local virtual lab.

**Authorized Target:** Ubuntu-OIBSIP-Target (`192.168.56.20`)

**Testing Environment:** Local VirtualBox lab

**Testing Date:** December 6, 2026

## Tool Used

### Nmap

Nmap (Network Mapper) was used to perform network reconnaissance against the authorized Ubuntu target.

The scans were used to:

- Identify accessible TCP ports
- Identify services associated with open ports
- Perform service and version detection
- Attempt remote operating system detection
- Gather information for basic security analysis

## Methodology

The assessment followed this process:

1. Configured Kali and Ubuntu on the same isolated VirtualBox internal network.
2. Assigned `192.168.56.10/24` to the Kali lab interface.
3. Assigned `192.168.56.20/24` to the Ubuntu lab interface.
4. Verified bidirectional connectivity between the systems.
5. Performed a basic Nmap scan.
6. Performed service and version detection.
7. Performed Nmap operating system detection.
8. Saved the scan outputs as text files.
9. Captured screenshots of the scan results.
10. Validated the discovered SSH service by establishing an SSH connection from Kali to Ubuntu.
11. Reviewed the results for their security significance.

## Nmap Commands Used

### 1. Basic Network Scan

```bash
nmap 192.168.56.20
```

### Purpose

The basic scan was used to identify accessible TCP ports and the services Nmap associated with them.

### Result

The target was reachable and Nmap identified one open TCP port:

```text
PORT   STATE SERVICE
22/tcp open  ssh
```

Nmap reported the other 999 scanned TCP ports as closed.

The scan also identified the target's network adapter as an Oracle VirtualBox virtual NIC.

---

### 2. Service and Version Detection

```bash
nmap -sV 192.168.56.20
```

### Purpose

The `-sV` option was used to probe the discovered service and identify additional information about the software listening on the open port.

### Result

Nmap returned:

```text
PORT   STATE SERVICE VERSION
22/tcp open  ssh     OpenSSH 10.2p1 Ubuntu 2ubuntu3.8 (Ubuntu Linux; protocol 2.0)
```

Nmap also reported:

```text
Service Info: OS: Linux; CPE: cpe:/o:linux:linux_kernel
```

This provided additional information beyond the basic scan by identifying the SSH implementation and version information presented by the service.

---

### 3. Operating System Detection

```bash
sudo nmap -O 192.168.56.20
```

### Purpose

The `-O` option was used to attempt remote operating system identification based on the target's network behavior.

### Result

Nmap successfully collected a TCP/IP fingerprint but reported:

```text
No exact OS matches for host
```

It also reported:

```text
Network Distance: 1 hop
```

Therefore, I did not treat the OS-detection scan as a successful identification of the target operating system.

This result also demonstrated an important distinction between service detection and OS fingerprinting. The service-version scan returned Ubuntu/Linux-related information from the SSH service, while the dedicated OS fingerprinting scan did not produce an exact operating-system match.

## Scan Results

The three scan outputs are stored in:

```text
nmap_scan_results.txt
service_version_scan.txt
os_detection_scan.txt
```

### Summary

| Scan | Command | Key Result |
|---|---|---|
| Basic Scan | `nmap 192.168.56.20` | TCP port 22 open; SSH |
| Service/Version Detection | `nmap -sV 192.168.56.20` | OpenSSH 10.2p1 Ubuntu 2ubuntu3.8 |
| OS Detection | `sudo nmap -O 192.168.56.20` | No exact OS match; TCP/IP fingerprint collected |

## Open Ports and Services

| Port | State | Service | Version | Observation |
|---|---|---|---|---|
| 22/tcp | Open | SSH | OpenSSH 10.2p1 Ubuntu 2ubuntu3.8 | SSH was remotely accessible from the Kali scanner |

Only one open port was identified among the default TCP ports scanned by Nmap.

## SSH Service Validation

Because TCP port 22 was identified as an SSH service, I performed a functional test from the Kali machine using:

```bash
ssh oibsip@192.168.56.20
```

The SSH connection was successfully established and an interactive shell was obtained on the Ubuntu target.

The successful connection provided additional confirmation that the SSH service discovered by Nmap was operational and accessible from the lab network.

A screenshot of the successful connection is included as supporting evidence.

## Security Observations

### Observation 1 - Exposed SSH Service

**Finding:**  
TCP port 22 was open and accessible from the Kali scanning machine. Service detection identified the service as OpenSSH 10.2p1 Ubuntu 2ubuntu3.8.

**Security significance:**  
SSH provides legitimate remote administration capability, but an accessible SSH service increases the network-accessible surface of a system. Access should therefore be restricted to authorized users and appropriately protected.

The presence of the SSH service alone was not treated as evidence of a vulnerability.

**Recommendation:**  

- Restrict SSH access to systems and users that require it.
- Use strong authentication.
- Keep the SSH implementation and underlying operating system appropriately maintained.
- Use firewall rules to limit unnecessary network exposure.

These controls will be explored further in Task 2 using UFW.

## Screenshots

The following evidence is stored in the `screenshots/` directory:

```text
screenshots/
├── basic-scan.png
├── service-version-scan.png
├── os-detection.png
└── ssh-validation.png
```

### Basic Scan

`basic-scan.png` documents the initial Nmap scan identifying TCP port 22 as open.

### Service and Version Detection

`service-version-scan.png` documents the Nmap `-sV` scan identifying the SSH implementation and version information.

### OS Detection

`os-detection.png` documents the Nmap `-O` scan and the result that no exact OS match was identified.

### SSH Validation

`ssh-validation.png` documents the successful SSH connection from the Kali scanner to the Ubuntu target.

## Ethical Considerations

All network scanning and service validation documented in this project was performed against systems within my own controlled virtual lab.

The target system was intentionally created for cybersecurity learning and testing. No external, public, or unauthorized systems were scanned as part of this task.

The techniques documented here were used for educational and defensive cybersecurity purposes.

## Key Takeaways

This task helped me connect basic network reconnaissance concepts with hands-on observation.

I learned that identifying an open port is only the first step. A basic Nmap scan identified TCP port 22 as SSH, while service-version detection provided more specific information about the OpenSSH implementation running behind that port.

The OS-detection scan was also useful because it showed that security tools do not always produce a precise answer. Even though service detection returned Ubuntu/Linux-related information, Nmap's dedicated OS fingerprinting did not produce an exact operating-system match. I therefore documented what Nmap actually observed instead of assuming a result.

Finally, successfully connecting to the SSH service demonstrated that the service identified during reconnaissance was genuinely reachable from another system on the lab network.

These observations provide a useful baseline for Task 2, where I will examine how host-based firewall rules can control network access.

## Evidence Files

```text
CyberSecurity-Task1-NmapScanning/
├── README.md
├── nmap_scan_results.txt
├── service_version_scan.txt
├── os_detection_scan.txt
└── screenshots/
    ├── basic-scan.png
    ├── service-version-scan.png
    ├── os-detection.png
    └── ssh-validation.png
```

## Status

**Completed**