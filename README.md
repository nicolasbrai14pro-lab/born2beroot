# Born2beRoot

System administration project - Setting up a Debian virtual machine.

## Description

This project guides you through setting up a Debian server with:
- LVM encrypted partitions
- SSH on port 4242
- UFW firewall
- Sudo configuration
- Strong password policy
- Monitoring script

## Files

| File | Description |
|------|-------------|
| `GUIDE_BORN2BEROOT.txt` | Complete step-by-step guide (French) |
| `monitoring.sh` | System monitoring script |

## Quick Start

1. Download Debian ISO from [debian.org](https://www.debian.org/download)
2. Create VM in VirtualBox (8GB+ disk, 1024MB RAM)
3. Follow `GUIDE_BORN2BEROOT.txt` for installation

## Monitoring Script

The `monitoring.sh` script displays:
- System architecture
- CPU info (physical & virtual)
- RAM usage
- Disk usage
- CPU load
- Last boot time
- LVM status
- Active connections
- Logged users
- Network info
- Sudo commands count

### Setup

```bash
# Copy to VM
sudo cp monitoring.sh /usr/local/bin/
sudo chmod +x /usr/local/bin/monitoring.sh

# Add to crontab
sudo crontab -e
# Add: */10 * * * * /usr/local/bin/monitoring.sh
```

## Key Commands

```bash
# Check services
sudo systemctl status sshd
sudo ufw status
aa-status

# User management
sudo adduser <username>
sudo usermod -aG sudo,user42 <username>
groups <username>

# Password policy
chage -l <username>
```

## Author

nbrai - 42 Student
