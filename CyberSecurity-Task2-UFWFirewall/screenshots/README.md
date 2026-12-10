# Task 2 - Basic Firewall Configuration with UFW

## Objective

The objective of this task was to configure and test a host-based firewall using UFW (Uncomplicated Firewall) within an authorized virtual lab environment.

The project focused on defining firewall rules, controlling access to selected TCP ports, verifying the active firewall configuration, and testing the effect of the firewall from a separate Kali Linux system.

## Lab Environment

| Component | Details |
|---|---|
| Firewall Machine | Ubuntu Server 26.04.1 LTS |
| Testing Machine | Kali Linux 2025.3 |
| Virtualization Platform | Oracle VirtualBox |
| Lab Network | OIBSIP-Lab |
| Network Type | VirtualBox Internal Network |
| Ubuntu Interface | enp0s8 |
| Ubuntu IP Address | 192.168.56.20/24 |
| Kali Interface | eth1 |
| Kali IP Address | 192.168.56.10/24 |

The same isolated virtual lab established during Task 1 was used for this task.

## Scope and Authorization

All firewall configuration and network testing was performed within my own local virtual lab.

The Ubuntu Server virtual machine was the system being protected by UFW, while the Kali Linux virtual machine was used to test network accessibility from another host.

**Firewall System:** Ubuntu-OIBSIP-Target (`192.168.56.20`)

**Authorized Testing System:** Kali Linux (`192.168.56.10`)

**Testing Environment:** Local VirtualBox lab

## Tool Used

### UFW

UFW (Uncomplicated Firewall) was used to configure host-based firewall rules on the Ubuntu target.

The configuration was designed to preserve authorized SSH access while restricting selected network ports.

## Initial Firewall State

Before configuring the firewall, I checked the UFW status using:

```bash
sudo ufw status verbose
```

The initial result was:

```text
Status: inactive
```

This established the pre-firewall baseline before the rules were activated.

## Firewall Configuration

The firewall policy implemented during this task consisted of the following rules:

| Port | Protocol/Service | Action | Purpose |
|---|---|---|---|
| 22 | SSH | Allow from `192.168.56.10` | Preserve SSH access from the authorized Kali system |
| 80 | HTTP | Deny | Block inbound HTTP traffic |
| 23 | Telnet | Deny | Prevent inbound Telnet access |
| 21 | FTP | Deny | Prevent inbound FTP control connections |

### SSH Rule

Rather than allowing SSH from any source, SSH access was restricted to the Kali lab system:

```bash
sudo ufw allow from 192.168.56.10 to any port 22 proto tcp
```

This allowed the authorized Kali machine to continue administering the Ubuntu target while reducing unnecessary SSH exposure within the lab.

### HTTP Rule

```bash
sudo ufw deny 80/tcp
```

### Telnet Rule

```bash
sudo ufw deny 23/tcp
```

### FTP Rule

```bash
sudo ufw deny 21/tcp
```

## Default Firewall Policies

The configuration uses the following default policies:

```bash
sudo ufw default deny incoming
sudo ufw default allow outgoing
```

This policy blocks unsolicited incoming connections unless they are explicitly permitted while allowing normal outbound connections from the target.

## Firewall Activation

After preparing the rules, UFW was enabled using:

```bash
sudo ufw enable
```

The active firewall configuration was then reviewed using:

```bash
sudo ufw status verbose
```

and:

```bash
sudo ufw status numbered
```

The resulting configuration showed UFW as active and included the SSH, HTTP, Telnet, and FTP rules.

## Testing and Verification

The firewall was tested externally from the Kali Linux machine rather than relying only on the UFW configuration displayed on Ubuntu.

### Authorized SSH Test

After UFW was enabled, I tested SSH access from the authorized Kali system.

The connection remained successful.

This demonstrated that activating the firewall did not prevent the authorized host at `192.168.56.10` from accessing the SSH service on TCP port 22.

### Selected Port Test

From Kali, I scanned the four ports covered by the firewall policy:

```bash
nmap -p 21,22,23,80 192.168.56.20
```

The observed result was:

```text
PORT   STATE     SERVICE
21/tcp filtered  ftp
22/tcp open      ssh
23/tcp filtered  telnet
80/tcp filtered  http
```

The complete output is stored in:

```text
ufw_port_test.txt
```

## Before-and-After Observations

| Port | Before UFW | After UFW | Observation |
|---|---|---|---|
| 22/tcp | Open | Open | Authorized SSH remained accessible from Kali |
| 21/tcp | Closed | Filtered | Firewall filtering was observed |
| 23/tcp | Closed | Filtered | Firewall filtering was observed |
| 80/tcp | Closed | Filtered | Firewall filtering was observed |

The denied ports were not running active services before UFW was enabled. Therefore, I did not interpret the results as UFW shutting down active FTP, Telnet, or HTTP services.

Instead, the external Nmap test demonstrated that the observed state of ports 21, 23, and 80 changed from closed to filtered after the firewall policy was activated, while the authorized SSH service remained reachable.

## Automation Script

A reusable Bash script was created as:

```text
ufw_configuration.sh
```

The script reproduces the firewall configuration by:

1. Resetting the existing UFW configuration.
2. Setting the default incoming policy to deny.
3. Setting the default outgoing policy to allow.
4. Allowing SSH from `192.168.56.10`.
5. Denying HTTP on TCP port 80.
6. Denying Telnet on TCP port 23.
7. Denying FTP on TCP port 21.
8. Enabling UFW.
9. Displaying the resulting firewall status.

The script was made executable using:

```bash
chmod +x ufw_configuration.sh
```

Its Bash syntax was checked using:

```bash
bash -n ufw_configuration.sh
```

The syntax check completed without reporting an error.

The script was not unnecessarily executed against the already working firewall configuration after validation because it begins by resetting the current UFW rules.

## Security Observations

### Observation 1 - Restricting SSH by Source

Task 1 established that SSH was remotely accessible on TCP port 22.

For this task, SSH access was restricted to the authorized Kali lab address, `192.168.56.10`, rather than allowing connections from any source.

This demonstrates how a firewall can reduce network exposure while preserving required administrative access.

### Observation 2 - Filtered Ports

After UFW was enabled, Nmap reported TCP ports 21, 23, and 80 as `filtered`.

Before the firewall was enabled, these ports were observed as closed because no corresponding service was listening.

The change in externally observed state provided evidence that the firewall was affecting probes to those ports.

### Observation 3 - Firewall Configuration Requires Validation

The firewall rules displayed on Ubuntu showed the intended policy, but the Kali system was used to test the policy from another host.

This provided external verification that SSH remained accessible while the denied ports were filtered.

## Screenshots

The following screenshots are included in the `screenshots/` directory:

```text
screenshots/
├── firewall-status-before.png
├── firewall-rules-added.png
├── firewall-rules.png
└── blocked-traffic-test.png
```

### Initial Firewall State

`firewall-status-before.png` documents the initial inactive UFW state.

### Added Rules

`firewall-rules-added.png` documents the rules prepared for SSH, HTTP, Telnet, and FTP.

### Active Firewall Configuration

`firewall-rules.png` documents the active UFW configuration, default policies, and numbered firewall rules.

### External Port Test

`blocked-traffic-test.png` documents the Nmap test from Kali showing SSH as open and FTP, Telnet, and HTTP as filtered.

## Ethical Considerations

All firewall configuration and network testing documented in this project was performed within my own controlled virtual lab.

The firewall was configured on a system I created specifically for cybersecurity learning and testing, and all network verification was performed from another authorized virtual machine in the same lab.

No external or unauthorized systems were tested.

## Key Takeaways

This task helped me understand the relationship between an installed network service, firewall policy, and what another system can actually observe over the network.

Task 1 established the baseline by showing SSH exposed on TCP port 22. In this task, I configured UFW to preserve required SSH access specifically from the authorized Kali machine while denying selected inbound traffic.

The before-and-after Nmap observations also reinforced the difference between `closed` and `filtered` ports. Before UFW was active, ports without listening services were reported as closed. After UFW was activated, the denied ports were reported as filtered.

I also learned the importance of testing firewall behavior from another host rather than relying only on the local firewall configuration.

## Evidence Files

```text
CyberSecurity-Task2-UFWFirewall/
├── README.md
├── ufw_configuration.sh
├── ufw_port_test.txt
└── screenshots/
    ├── firewall-status-before.png
    ├── firewall-rules-added.png
    ├── firewall-rules.png
    └── blocked-traffic-test.png
```

## Status

**Completed**