# automated-reconnaissance-framework
Bash-based security automation framework for subdomain enumeration, live host detection, and port scanning.
# Automated Reconnaissance Framework

![Bash](https://img.shields.io/badge/Language-Bash-green)
![Linux](https://img.shields.io/badge/Platform-Linux-blue)
![Cybersecurity](https://img.shields.io/badge/Domain-Cybersecurity-red)

## Project Overview

A Bash-based reconnaissance automation framework developed
during my cybersecurity internship in 2025.

The framework integrates multiple security tools into a
single workflow for subdomain enumeration, live host
detection, and port discovery.

## Key Features

- Automated subdomain enumeration
- Duplicate removal and data normalization
- HTTP/HTTPS live host detection
- Open port discovery
- Domain-specific output organization
- Repeatable reconnaissance workflow

## Tools and Technologies

| Tool | Purpose |
|---|---|
| Bash | Workflow automation |
| Subfinder | Subdomain enumeration |
| Assetfinder | Asset discovery |
| HTTPX | Live host detection |
| Naabu | Port scanning |
| Kali Linux | Execution environment |

## Framework Architecture

```mermaid
flowchart TD
    A[Authorized Target] --> B[Subfinder]
    A --> C[Assetfinder]
    B --> D[Merge and Deduplicate]
    C --> D
    D --> E[HTTPX - Live Host Detection]
    E --> F[Normalize Hostnames]
    F --> G[Naabu - Port Discovery]
    G --> H[Organized Reconnaissance Results]
```

## Reconnaissance Case Study

A separate reconnaissance exercise conducted during
the internship produced the following results:

| Metric | Result |
|---|---|
| Subdomains discovered | 14 |
| Live hosts identified | 13 |
| Live host percentage | 92.86% |
| Open port entries documented | 6 |

Target identifiers have been omitted for privacy.

## Security Applications

- Attack surface assessment
- Asset inventory and discovery
- Exposure management
- Penetration testing preparation
- Security research and automation

## Future Enhancements

- Structured JSON and CSV reporting
- Scope validation and rate limiting
- Error handling and execution logging
- Interactive reporting dashboard

## Ethical Use

This project is intended for educational purposes and
authorized security assessments only. Always obtain
explicit permission before testing any infrastructure.

## Author

**Ronit Khokale**

B.Tech Computer Science and IT (Cybersecurity)

Interests: Security Automation, Penetration Testing,
Network Security and Threat Intelligence.
