---
title: Nmap
domain: Network
icon: fas fa-network-wired
description: Network discovery, TCP/UDP port scanning, service enumeration, and NSE scripts.
order: 1
---

[← Back to Cheatsheets](/cheatsheets/)

## Host Discovery

Discover live hosts on a subnet without port scanning:

```text
$ nmap -sn 192.168.1.0/24
Nmap scan report for 192.168.1.1
Host is up (0.0021s latency).
Nmap scan report for 192.168.1.42
Host is up (0.0045s latency).
Nmap done: 256 IP addresses (2 hosts up) scanned in 2.14 seconds
```

## Quick Service & Default Script Scan

Scan top 1000 TCP ports with version detection (`-sV`) and default scripts (`-sC`), saving output:

```text
$ nmap -sC -sV -oN scan.txt 10.10.10.10
PORT   STATE SERVICE VERSION
22/tcp open  ssh     OpenSSH 8.9p1 Ubuntu 3ubuntu0.6
80/tcp open  http    Apache httpd 2.4.52 ((Ubuntu))
|_http-title: CTF Portal
```

## Full TCP Port Scan

Find non-standard high ports quickly across all 65,535 TCP ports:

```text
$ nmap -p- --min-rate 1000 -T4 10.10.10.10
PORT      STATE SERVICE
22/tcp    open  ssh
80/tcp    open  http
8080/tcp  open  http-proxy
31337/tcp open  Elite
```

## Targeted Deep Scan on Discovered Ports

Run `-sC -sV` only on the open ports you already found:

```text
$ nmap -p 22,80,8080,31337 -sC -sV -oN detailed.txt 10.10.10.10
PORT      STATE SERVICE    VERSION
8080/tcp  open  http-proxy Werkzeug/3.0.1 Python/3.11.6
|_http-title: Admin Panel
```

## UDP Port Scan

Check the most common UDP services (DNS, SNMP, TFTP, NTP):

```text
$ sudo nmap -sU --top-ports 50 10.10.10.10
PORT    STATE         SERVICE
53/tcp  open          domain
161/udp open|filtered snmp
```

## OS Detection & Aggressive Scan

Combine OS fingerprinting, version detection, scripts, and traceroute:

```text
$ sudo nmap -A -p 22,80 10.10.10.10
OS details: Linux 5.4 - 5.15
Network Distance: 2 hops
```

## Running Specific NSE Scripts

Use targeted Nmap Scripting Engine scripts (HTTP headers, SMB shares, DNS, etc.):

```text
$ nmap -p 80 --script http-enum,http-headers 10.10.10.10
PORT   STATE SERVICE
80/tcp open  http
| http-enum:
|   /robots.txt: Robots file
|   /admin/: Potentially interesting folder
```

## Skip Host Discovery (Ping Blocked)

Treat the target as online when ICMP ping is filtered by a firewall:

```text
$ nmap -Pn -sV -p 80,443 10.10.10.10
PORT    STATE SERVICE VERSION
443/tcp open  ssl/http nginx 1.24.0
```
