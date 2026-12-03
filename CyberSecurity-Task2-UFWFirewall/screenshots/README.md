# Task 2 - Basic Firewall Configuration with UFW

## Objective

The objective of this task is to configure and test a host-based firewall using UFW (Uncomplicated Firewall) in an authorized lab environment.

The project will focus on creating firewall rules, verifying that the rules are active, testing their effect on network traffic, and documenting how firewall configuration can reduce unnecessary network exposure.

## Lab Environment

| Component | Details |
|---|---|
| Firewall Machine | [To be completed after lab setup] |
| Testing Machine | [To be completed after lab setup] |
| Virtualization Platform | VirtualBox |
| Network Configuration | [To be completed after lab setup] |
| Firewall Machine IP | [To be completed after lab setup] |
| Testing Machine IP | [To be completed after lab setup] |

## Scope and Authorization

All firewall configuration and network testing performed for this project will be limited to systems within my authorized lab environment.

**System being configured:** [To be completed after lab setup]

**Testing Environment:** Local virtual lab

**Testing Date:** [To be completed after lab]

## Tool Used

### UFW

UFW (Uncomplicated Firewall) is a firewall management tool for Linux systems. In this project, UFW will be used to define and manage host-based firewall rules within the lab environment.

## Methodology

The firewall configuration process will include:

1. Confirming the initial firewall state.
2. Reviewing the network services relevant to the lab.
3. Configuring the required UFW rules.
4. Allowing SSH traffic as required by the task.
5. Denying HTTP traffic as required by the task.
6. Adding at least two additional firewall rules.
7. Verifying the active firewall configuration.
8. Testing allowed and blocked network traffic.
9. Comparing network accessibility before and after the firewall configuration.
10. Creating a reusable UFW configuration script.

## Initial Firewall State

The firewall state before configuration will be documented here.

```text
[To be completed after lab]
```

## UFW Rules

Only rules actually configured during the lab will be documented in this section.

| Rule | Action | Purpose | Result |
|---|---|---|---|
| SSH | Allow | Permit authorized SSH connectivity | [TBD] |
| HTTP | Deny | Block HTTP traffic as required by the task | [TBD] |
| Additional Rule 1 | [TBD] | [To be determined from the lab] | [TBD] |
| Additional Rule 2 | [TBD] | [To be determined from the lab] | [TBD] |

## Commands Used

Commands will be added as they are actually executed during the lab.

### Firewall Status

```bash
[Command will be documented during the lab]
```

**Purpose:**  
[To be completed during lab]

### SSH Rule

```bash
[Command will be documented during the lab]
```

**Purpose:**  
[To be completed during lab]

### HTTP Rule

```bash
[Command will be documented during the lab]
```

**Purpose:**  
[To be completed during lab]

### Additional Rules

```bash
[Commands will be documented during the lab]
```

**Purpose:**  
[To be completed during lab]

## Testing and Verification

After configuring UFW, the active rules and their effect on network connectivity will be tested and documented.

### Firewall Rule Verification

**Method:**  
[To be completed during lab]

**Observed Result:**  
[To be completed after lab]

### Allowed Traffic Test

**Test:**  
[To be completed during lab]

**Observed Result:**  
[To be completed after lab]

### Blocked Traffic Test

**Test:**  
[To be completed during lab]

**Observed Result:**  
[To be completed after lab]

## Before-and-After Observations

This section will compare the network exposure observed before and after the firewall configuration.

| Observation | Before UFW Configuration | After UFW Configuration |
|---|---|---|
| SSH connectivity | [TBD] | [TBD] |
| HTTP connectivity | [TBD] | [TBD] |
| Additional Rule 1 | [TBD] | [TBD] |
| Additional Rule 2 | [TBD] | [TBD] |

Only behavior actually observed during testing will be recorded.

## Automation Script

A reusable shell script named:

```text
ufw_configuration.sh
```

will be created after the firewall rules have been tested and verified.

The script will contain the UFW configuration commands used during the lab so that the required firewall configuration can be reproduced.

**Script status:**  
[To be completed after lab]

## Security Observations

### Observation 1

**Finding:**  
[To be completed after lab]

**Security significance:**  
[To be completed after lab]

**Recommendation:**  
[To be completed after lab]

Additional observations will be added only when supported by the actual lab results.

## Screenshots

Screenshots captured during the lab will be stored in the `screenshots/` directory.

Planned evidence includes:

- Initial firewall status
- Configured UFW rules
- Active firewall status
- Allowed traffic test
- Blocked traffic test
- Relevant before-and-after observations

Actual screenshots will be added after the configuration and tests are performed.

## Ethical Considerations

Firewall configuration can affect network accessibility and system availability. All configuration changes and connectivity tests documented in this project will therefore be performed only within my authorized lab environment.

The project is intended for educational and defensive cybersecurity purposes.

## Key Takeaways

[To be completed after the lab]

This section will summarize what I learned about host-based firewall configuration, network access control, rule verification, and testing the effectiveness of firewall policies.

## Evidence Files

The project is expected to contain the following evidence as the task is completed:

```text
CyberSecurity-Task2-UFWFirewall/
├── README.md
├── ufw_configuration.sh
└── screenshots/
    ├── firewall-status.png
    ├── firewall-rules.png
    └── traffic-test.png
```

The screenshot filenames may be adjusted to accurately describe the evidence generated during the lab.

## Status

**Planned - Lab work not yet completed.**