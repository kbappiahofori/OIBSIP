# Task 8 - Capture Network Traffic with Wireshark

## Objective

The objective of this task is to capture and analyze network traffic using Wireshark in an authorized lab environment.

The project will focus on examining HTTP, DNS, and TCP traffic, analyzing the TCP three-way handshake, identifying unencrypted information where observable, and developing a practical understanding of how network protocols appear at the packet level.

## Lab Environment

| Component | Details |
|---|---|
| Capture Machine | [To be completed after lab setup] |
| Operating System | [To be completed after lab setup] |
| Virtualization Platform | VirtualBox |
| Network Configuration | [To be completed after lab setup] |
| Network Interface | [To be completed during lab] |
| IP Address | [To be completed during lab] |
| Capture Duration | [To be completed during lab] |

## Scope and Authorization

All network traffic captured and analyzed for this project will be generated within an authorized lab environment.

**Capture Environment:** Local virtual lab

**Authorized Systems:** [To be completed after lab setup]

**Capture Date:** [To be completed after lab]

Traffic belonging to other users or unauthorized systems will not be intentionally captured or analyzed.

## Tool Used

### Wireshark

Wireshark is a network protocol analyzer used to capture and inspect network traffic.

In this project, Wireshark will be used to observe network communication, apply protocol filters, examine individual packets, and investigate how common network protocols behave.

## Methodology

The traffic analysis process will include:

1. Selecting the appropriate network interface.
2. Starting a live packet capture.
3. Generating authorized network activity within the lab.
4. Capturing traffic for the required period.
5. Applying HTTP, DNS, and TCP display filters.
6. Examining relevant packets in detail.
7. Identifying and analyzing a complete TCP three-way handshake.
8. Looking for observable unencrypted information in authorized test traffic.
9. Comparing the security characteristics of HTTP and HTTPS.
10. Saving the packet capture as evidence.
11. Capturing screenshots of relevant observations.

## Traffic Capture

### Network Interface

**Interface used:**  
[To be completed during lab]

**Reason for selecting this interface:**  
[To be completed during lab]

### Capture Duration

**Duration:**  
[To be completed during lab]

### Capture File

The packet capture will be saved as:

```text
wireshark_capture.pcap
```

**Status:**  
[To be completed after capture]

## HTTP Analysis

The HTTP traffic observed during the authorized capture will be documented in this section.

### Display Filter

```text
[Filter will be documented during the lab]
```

### Observation

**Source:**  
[To be completed after lab]

**Destination:**  
[To be completed after lab]

**Relevant protocol information:**  
[To be completed after lab]

**Security significance:**  
[To be completed after lab]

## DNS Analysis

The DNS traffic observed during the capture will be documented in this section.

### Display Filter

```text
[Filter will be documented during the lab]
```

### Observation

**Query or activity observed:**  
[To be completed after lab]

**Source:**  
[To be completed after lab]

**Destination:**  
[To be completed after lab]

**Security significance:**  
[To be completed after lab]

## TCP Analysis

TCP traffic observed during the packet capture will be examined in this section.

### Display Filter

```text
[Filter will be documented during the lab]
```

### Observation

[To be completed after lab]

## TCP Three-Way Handshake

A complete TCP connection establishment will be identified and analyzed.

The analysis will examine the following sequence:

```text
Client                         Server
  |                              |
  | -------- SYN --------------> |
  | <----- SYN-ACK ------------- |
  | -------- ACK --------------> |
  |                              |
  |      Connection established  |
```

### SYN

**Source:**  
[To be completed after lab]

**Destination:**  
[To be completed after lab]

**Packet details:**  
[To be completed after lab]

### SYN-ACK

**Source:**  
[To be completed after lab]

**Destination:**  
[To be completed after lab]

**Packet details:**  
[To be completed after lab]

### ACK

**Source:**  
[To be completed after lab]

**Destination:**  
[To be completed after lab]

**Packet details:**  
[To be completed after lab]

### Handshake Analysis

[To be completed after lab]

A screenshot showing the observed SYN, SYN-ACK, and ACK sequence will be included as evidence.

## Unencrypted Traffic Observation

This section will document any unencrypted information intentionally generated and observed within the authorized lab environment.

**Protocol:**  
[To be completed after lab]

**Information observed:**  
[To be completed after lab]

**Security significance:**  
[To be completed after lab]

No sensitive real-world credentials or personal information will be intentionally included in the lab traffic.

## HTTP vs HTTPS

### HTTP

[To be completed based on the lab observations and supporting research]

### HTTPS

[To be completed based on the lab observations and supporting research]

### Security Comparison

[To be completed after lab]

## Glossary

### Packet

[To be completed]

### Protocol

[To be completed]

### Port

[To be completed]

### Payload

[To be completed]

### Handshake

[To be completed]

## Security Observations

The security implications identified from the captured traffic will be documented in this section.

### Observation 1

**Finding:**  
[To be completed after lab]

**Security significance:**  
[To be completed after lab]

**Recommendation:**  
[To be completed after lab]

Additional observations will be documented only when supported by the actual packet capture.

## Screenshots

Screenshots captured during the lab will be stored in the `screenshots/` directory.

Planned evidence includes:

- Wireshark capture overview
- HTTP-filtered traffic
- DNS-filtered traffic
- TCP-filtered traffic
- TCP three-way handshake
- Relevant unencrypted test traffic

Actual screenshots will be added after the traffic capture and analysis are completed.

## Ethical Considerations

Packet capture can expose information transmitted across a network. Network traffic should therefore only be captured and analyzed when the tester owns the environment or has explicit authorization to monitor it.

All traffic analyzed in this project will be limited to my authorized lab environment and used for educational and defensive cybersecurity purposes.

## Key Takeaways

[To be completed after the lab]

This section will summarize what I learned about packet capture, protocol analysis, TCP connection establishment, unencrypted network communication, and the role of Wireshark in network security analysis.

## Evidence Files

The project is expected to contain the following evidence as the task is completed:

```text
CyberSecurity-Task8-WiresharkTrafficAnalysis/
├── README.md
├── wireshark_capture.pcap
└── screenshots/
    ├── capture-overview.png
    ├── http-filter.png
    ├── dns-filter.png
    ├── tcp-filter.png
    ├── tcp-handshake.png
    └── unencrypted-traffic.png
```

The filenames may be adjusted to accurately describe the evidence generated during the lab.

## Status

**Planned - Lab work not yet completed.**