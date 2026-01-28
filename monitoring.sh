#!/bin/bash

# Architecture
ARCH=$(uname -a)

# CPU physical
PCPU=$(grep "physical id" /proc/cpuinfo | sort -u | wc -l)

# vCPU
VCPU=$(grep -c "^processor" /proc/cpuinfo)

# Memory Usage
MEM_TOTAL=$(free -m | awk '/Mem:/ {print $2}')
MEM_USED=$(free -m | awk '/Mem:/ {print $3}')
MEM_PERC=$(free | awk '/Mem:/ {printf("%.2f"), $3/$2*100}')

# Disk Usage
DISK_TOTAL=$(df -BG --total | awk '/total/ {print $2}' | tr -d 'G')
DISK_USED=$(df -BG --total | awk '/total/ {print $3}' | tr -d 'G')
DISK_PERC=$(df --total | awk '/total/ {print $5}')

# CPU load
CPU_LOAD=$(top -bn1 | grep "Cpu(s)" | awk '{print $2}' | cut -d'%' -f1)

# Last boot
LAST_BOOT=$(who -b | awk '{print $3, $4}')

# LVM use
LVM=$(lsblk | grep -q "lvm" && echo "yes" || echo "no")

# TCP Connections
TCP=$(ss -t | grep -c ESTAB)

# User log
USERS=$(who | wc -l)

# Network
IP=$(hostname -I | awk '{print $1}')
MAC=$(ip link | grep -A1 "state UP" | grep link/ether | awk '{print $2}')

# Sudo commands
SUDO_CMD=$(grep -c "COMMAND" /var/log/sudo/sudo.log 2>/dev/null || echo "0")

wall "	#Architecture: $ARCH
	#CPU physical: $PCPU
	#vCPU: $VCPU
	#Memory Usage: ${MEM_USED}/${MEM_TOTAL}MB (${MEM_PERC}%)
	#Disk Usage: ${DISK_USED}/${DISK_TOTAL}GB (${DISK_PERC})
	#CPU load: ${CPU_LOAD}%
	#Last boot: $LAST_BOOT
	#LVM use: $LVM
	#Connections TCP: $TCP ESTABLISHED
	#User log: $USERS
	#Network: IP $IP ($MAC)
	#Sudo: $SUDO_CMD cmd"
