# Windows Administration Tools

PowerShell scripts for Windows system administration and troubleshooting.

## Available Scripts

### 1. Get-SystemInfo.ps1

Collects basic information about the local computer:

- Computer name
- Manufacturer and model
- Windows version and build
- CPU information
- Installed RAM
- Disk information
- Network adapters
- System uptime

**Run:**

```powershell
.\Get-SystemInfo.ps1
```

### 2. Test-Network.ps1

Performs basic network diagnostics:

- DNS resolution
- ICMP Ping
- TCP port connectivity

**Run:**

```powershell
.\Test-Network.ps1 -Target "google.com"
```

**Custom ports:**

```powershell
.\Test-Network.ps1 -Target "192.168.1.1" -Ports 80,443,3389
```

## Requirements

- Windows PowerShell 5.1 or newer
- Network connectivity for network diagnostics

## Notes

Scripts are intended for system administration, troubleshooting and learning purposes.
