#!/bin/bash


## Architecture
architecture=$(uname -a)

## CPU
cpu_count=$(grep -c "^processor" /proc/cpuinfo)
# look at "siblings        : 12"

## RAM
ram_usage=$(free --mega | grep "Mem" | awk '{print $3}')
ram_total=$(free --mega | grep "Mem" | awk '{print $2}')
ram_percent=$(free | grep "Mem" | awk '{printf("%.2f", ($3/$2 * 100.0))}')

## Disk
# maybe use "^/dev/" check if tmp counts
disk_usage=$(df -m | grep "/dev/" | grep -v "/boot" | awk '{disk_usage += $3} END {print disk_usage}')
disk_total=$(df -m | grep "/dev/" | grep -v "/boot" | awk '{disk_total += $2} END {printf ("%.fGb"), disk_total/1024}')
disk_percent=$(df -m | grep "/dev/" | grep -v "/boot" | awk '{disk_usage += $3} {disk_total+= $2} END {printf("%d"), disk_usage/disk_total*100}')

## CPU Load
# top load: 1, 5, and 15 minutes
cpu_load=$(top -bn1 | grep "load" | awk '{printf "%.1f", $10*100}')

## Last boot
# -s = since
last_boot=$(uptime -s)

## LVM
lvm_active=$(if [ "$(lsblk | grep -c "lvm")" -gt 0 ]; then echo yes; else echo no; fi)

## TCP Connections
# ss to investigate sockets
# -t for tcp & -a for all
tcp_connection=$(ss -ta | grep -c "ESTAB")

## Users logged
user_logged=$(users | wc -w)

## Internet
# check if hostname works
ipv4=$(hostname -I)
mac=$(ip link | grep "link/ether" | awk '{print $2}')

# SUDo
sudo_count=$(journalctl -q _COMM=sudo | grep -c "COMMAND=")

wall  "	#Architecture: $architecture
	#CPU physical: $cpu_count
	#vCPU: $cpu_count
	#Memory Usage: $ram_usage/${ram_total}MB ($ram_percent%)
	#Disk Usage: $disk_usage/${disk_total} ($disk_percent%)
	#CPU load: $cpu_load
	#Last boot: $last_boot
	#LVM use: $lvm_active
	#Connections TCP: $tcp_connection ESTABLISHED
	#User log: $user_logged
	#Network: IP $ipv4($mac)
	#Sudo: $sudo_count cmd"
