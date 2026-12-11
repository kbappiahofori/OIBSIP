# Task 2 - Basic Firewall Configuration with UFW

## Objective

The objective of this task was to configure and test a host-based firewall using UFW (Uncomplicated Firewall) within an authorized virtual lab environment.

The project focused on creating firewall rules, controlling access to selected TCP ports, verifying that the rules were active, testing their effect from a separate Kali Linux system, and creating a reusable Bash script that reproduces the firewall configuration.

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

The Ubuntu Server virtual machine was the system protected by UFW, while the Kali Linux virtual machine was used to test network accessibility from another host.

**Firewall System:** Ubuntu-OIBSIP-Target (`192.168.56.20`)

**Authorized Testing System:** Kali Linux (`192.168.56.10`)

**Testing Environment:** Local Oracle VirtualBox lab

## Tool Used

### UFW

UFW (Uncomplicated Firewall) was used to configure and manage host-based firewall rules on the Ubuntu target.

## UFW Installation

UFW was already installed on the Ubuntu Server virtual machine used for this task, so no additional installation was required.

Its availability was verified by successfully running:

```bash
sudo ufw status verbose
```

The initial result showed that UFW was installed but inactive.

## What a Firewall Does

A firewall controls network traffic according to defined security rules.

A host-based firewall such as UFW applies those rules directly on the protected system. It can allow required connections, deny unwanted traffic, and reduce the network-accessible surface of the host.

A useful firewall policy should preserve legitimate network access while limiting unnecessary exposure.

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

| Port | Protocol / Service | Action | Purpose |
|---|---|---|---|
| 22 | SSH | Allow from `192.168.56.10` | Preserve authorized SSH administration from Kali |
| 80 | HTTP | Deny | Block inbound HTTP traffic as required by the task |
| 23 | Telnet | Deny | Prevent unnecessary Telnet access |
| 21 | FTP | Deny | Prevent unnecessary FTP control connections |

### SSH Rule

Rather than permitting SSH access from any source, SSH was restricted to the authorized Kali system:

```bash
sudo ufw allow from 192.168.56.10 to any port 22 proto tcp
```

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

## Rule Selection Rationale

### SSH on TCP Port 22

Task 1 established that SSH was required for authorized remote administration of the Ubuntu target.

SSH access was therefore preserved but restricted to the known Kali lab address, `192.168.56.10`, rather than being allowed from any source.

### HTTP on TCP Port 80

Denying HTTP on TCP port 80 was an explicit requirement of the task.

### Telnet on TCP Port 23

Telnet was not required within the lab, so inbound connections to TCP port 23 were denied.

Traditional Telnet sessions do not provide encryption for transmitted session data, making unnecessary Telnet exposure undesirable.

### FTP on TCP Port 21

FTP was also not required within the lab, so inbound FTP control connections on TCP port 21 were denied.

Traditional FTP does not protect authentication and file-transfer traffic with encryption, so unnecessary FTP exposure was not required for this system.

## Default Firewall Policies

The reproducible firewall configuration uses:

```bash
sudo ufw default deny incoming
sudo ufw default allow outgoing
```

This policy denies unsolicited incoming connections unless they are explicitly permitted while allowing normal outbound connections initiated by the target.

## Firewall Activation

After preparing the rules, UFW was enabled using:

```bash
sudo ufw enable
```

The active firewall configuration was reviewed using:

```bash
sudo ufw status verbose
```

and:

```bash
sudo ufw status numbered
```

UFW reported an active firewall with the intended SSH, HTTP, Telnet, and FTP rules.

## Testing and Verification

The firewall was tested externally from the Kali Linux machine rather than relying only on the configuration displayed locally on Ubuntu.

### Authorized SSH Test

After UFW was enabled, SSH access was tested from the authorized Kali system.

The SSH connection remained successful.

This demonstrated that activating the firewall preserved authorized administrative access from `192.168.56.10` to TCP port 22.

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

The original port-test output is stored in:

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

The denied ports were not running active services before UFW was enabled.

Therefore, I did not interpret the results as UFW shutting down active FTP, Telnet, or HTTP services.

Instead, the external Nmap test demonstrated that the observed state of ports 21, 23, and 80 changed from closed to filtered after the firewall policy was activated, while authorized SSH remained reachable.

## Automation Script

A reusable Bash script was created as:

```text
ufw_configuration.sh
```

The script performs the following actions in sequence:

1. Resets the existing UFW configuration.
2. Sets the default incoming policy to deny.
3. Sets the default outgoing policy to allow.
4. Allows SSH from `192.168.56.10`.
5. Denies HTTP on TCP port 80.
6. Denies Telnet on TCP port 23.
7. Denies FTP on TCP port 21.
8. Enables UFW.
9. Displays the resulting firewall status.

The script was made executable using:

```bash
chmod +x ufw_configuration.sh
```

Its Bash syntax was initially checked using:

```bash
bash -n ufw_configuration.sh
```

The syntax check completed without reporting an error.

## Automation Script Execution Test

The script was subsequently executed directly from the Ubuntu VirtualBox console:

```bash
./ufw_configuration.sh
```

Using the local VirtualBox console ensured that local administrative access to the target would remain available even if the firewall configuration unexpectedly interrupted SSH connectivity.

The script completed successfully and:

- Reset the existing UFW configuration.
- Set the default incoming policy to `deny`.
- Set the default outgoing policy to `allow`.
- Allowed SSH from `192.168.56.10`.
- Denied TCP port 80.
- Denied TCP port 23.
- Denied TCP port 21.
- Enabled UFW.
- Displayed the resulting active firewall configuration.

The final UFW output reported:

```text
Status: active
Logging: on (low)
Default: deny (incoming), allow (outgoing), disabled (routed)
```

and displayed the intended firewall rules.

The successful script execution is documented in:

```text
screenshots/script-execution.png
```

## Independent Post-Script Verification

After executing the automation script, its externally observable behavior was independently tested again from Kali.

The following Nmap command was used:

```bash
nmap -p 21,22,23,80 192.168.56.20
```

The result reproduced the intended behavior:

```text
21/tcp filtered
22/tcp open
23/tcp filtered
80/tcp filtered
```

SSH connectivity was then tested again:

```bash
ssh oibsip@192.168.56.20
```

The SSH login succeeded.

This confirmed that the automation script was not merely syntactically valid. It executed successfully, recreated the intended firewall policy, reproduced the expected externally observed port behavior, and preserved authorized SSH access from Kali.

The post-script Nmap and SSH validation is documented in:

```text
screenshots/post-script-verification.png
```

## Security Observations

### Observation 1 - Restricting SSH by Source

Task 1 established that SSH was remotely accessible on TCP port 22.

For this task, SSH access was restricted to the authorized Kali lab address, `192.168.56.10`, rather than allowing connections from any source.

This demonstrated how a firewall can reduce network exposure while preserving legitimate administrative access.

### Observation 2 - Filtered Ports

After UFW was enabled, Nmap reported TCP ports 21, 23, and 80 as `filtered`.

Before the firewall was enabled, these ports were observed as closed because no corresponding service was listening.

The change in externally observed state provided evidence that the firewall was affecting probes to those ports.

### Observation 3 - Local Configuration and External Validation

The UFW status on Ubuntu showed the intended firewall configuration, while Kali was used to test the policy independently from another host.

This provided stronger verification than relying only on the local firewall configuration.

### Observation 4 - Automation Requires Runtime Testing

The Bash syntax check established that the script could be parsed without syntax errors, but runtime testing provided stronger evidence.

Executing the script and independently retesting the resulting network behavior demonstrated that the automation successfully reproduced the intended configuration.

## Screenshots

The following screenshots are included in the `screenshots/` directory:

```text
screenshots/
├── firewall-status-before.png
├── firewall-rules-added.png
├── firewall-rules.png
├── blocked-traffic-test.png
├── script-execution.png
└── post-script-verification.png
```

### Initial Firewall State

`firewall-status-before.png` documents the initial inactive UFW state.

### Added Rules

`firewall-rules-added.png` documents the SSH, HTTP, Telnet, and FTP rules prepared for the firewall policy.

### Active Firewall Configuration

`firewall-rules.png` documents the active UFW configuration, default policies, and numbered firewall rules.

### Initial External Port Test

`blocked-traffic-test.png` documents the initial Nmap verification from Kali after the firewall was configured, showing SSH as open while FTP, Telnet, and HTTP were filtered.

### Automation Script Execution

`script-execution.png` documents the successful execution of `ufw_configuration.sh` and the resulting active firewall configuration.

### Post-Script External Verification

`post-script-verification.png` documents the independent verification performed from Kali after the automation script was executed.

The screenshot shows the reproduced Nmap results:

```text
21/tcp filtered
22/tcp open
23/tcp filtered
80/tcp filtered
```

and the subsequent successful SSH login to the Ubuntu target.

Together, `script-execution.png` and `post-script-verification.png` provide evidence that the automation script executed successfully and reproduced the intended firewall behavior.

## Ethical Considerations

All firewall configuration and network testing documented in this project was performed within my own controlled virtual lab.

The firewall was configured on a system created specifically for cybersecurity learning and testing, and all network verification was performed from another authorized virtual machine within the same lab.

No external or unauthorized systems were tested.

## Key Takeaways

This task helped me understand the relationship between an installed network service, firewall policy, external network visibility, and reproducible security configuration.

Task 1 established the baseline by showing SSH exposed on TCP port 22. In this task, I configured UFW to preserve required SSH access specifically from the authorized Kali machine while denying selected inbound traffic.

The before-and-after Nmap observations reinforced the difference between `closed` and `filtered` ports. Before UFW was active, ports without listening services were reported as closed. After UFW was activated, the denied ports were reported as filtered.

The task also demonstrated why firewall behavior should be tested from another host rather than relying only on local configuration output.

Finally, executing and externally validating the automation script demonstrated the difference between checking a script for syntax and proving that it can actually reproduce the intended security configuration.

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
    ├── blocked-traffic-test.png
    ├── script-execution.png
    └── post-script-verification.png
```

## Status

**Completed**