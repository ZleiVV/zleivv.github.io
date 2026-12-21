---
title: Wireshark / tshark
domain: Network
icon: fas fa-wave-square
description: Packet capture (PCAP / PCAPNG) inspection, protocol filters, and object extraction.
order: 2
---

[← Back to Cheatsheets](/cheatsheets/)

## Protocol Hierarchy Overview

See which protocols appear in a capture file before digging in:

```text
$ tshark -r capture.pcap -q -z io,phs
eth        frames:412 bytes:189420
  ip       frames:408 bytes:188910
    tcp    frames:350 bytes:175200
      http frames:42  bytes:31040
      ftp  frames:18  bytes:1540
    udp    frames:58  bytes:13710
      dns  frames:58  bytes:13710
```

## List TCP Conversations

Identify the main hosts and ports talking to each other:

```text
$ tshark -r capture.pcap -q -z conv,tcp
10.20.144.150:49152 <-> 10.20.144.151:21   Frames:34  Bytes:2890
10.20.144.150:49158 <-> 10.20.144.151:80   Frames:62  Bytes:48120
```

## Filter HTTP Requests

Extract HTTP methods, hosts, and requested URIs:

```text
$ tshark -r capture.pcap -Y http.request -T fields -e http.request.method -e http.host -e http.request.uri
GET   challenge.local   /index.html
POST  challenge.local   /login.php
GET   challenge.local   /secret/flag.txt
```

## Filter FTP Traffic

Inspect cleartext FTP authentication and commands:

```text
$ tshark -r ch1.pcap -Y ftp
 9  4.217350 10.20.144.151 -> 10.20.144.150 FTP Response: 331 Enter password.
11  7.639420 10.20.144.150 -> 10.20.144.151 FTP Request: PASS cdts3500
```

## Follow a TCP Stream in ASCII

Reconstruct the full text payload of TCP stream `0`:

```text
$ tshark -r capture.pcap -q -z follow,tcp,ascii,0
===================================================================
Follow: tcp,ascii
Node 0: 10.20.144.150:49152
Node 1: 10.20.144.151:21
220 (vsFTPd 3.0.3)
USER anonymous
331 Please specify the password.
...
```

## Export HTTP Files / Objects

Automatically extract downloaded files (images, zips, scripts) from HTTP traffic:

```text
$ tshark -r capture.pcap --export-objects http,./exported_http
$ ls ./exported_http
index.html  archive.zip  secret.png
```

## Extract DNS Queries

Spot DNS tunneling or exfiltrated subdomains:

```text
$ tshark -r capture.pcap -Y "dns.flags.response == 0" -T fields -e dns.qry.name
666c6167.exfil.local
7b646e73.exfil.local
```

## Search for a Keyword Across Packet Payloads

Quickly locate frames containing a string like `flag` or `password`:

```text
$ tshark -r capture.pcap -Y 'frame contains "flag"'
 42  12.401120 10.0.0.5 -> 10.0.0.1 HTTP GET /flag.txt HTTP/1.1
```

## Extract HTTP Basic Auth Headers

Pull `Authorization: Basic` credentials straight out of captured HTTP traffic:

```text
$ tshark -r capture.pcap -Y http.authorization -T fields -e http.authorization
Basic dXNlcm5hbWU6cGFzc3dvcmQ=
```

## Inspect IPv4 TTL & ICMP Types (Traceroute)

Track `ip.ttl` alongside ICMP type (`8` = Echo Request, `11` = TTL Exceeded, `0` = Echo Reply):

```text
$ tshark -r capture.pcap -Y icmp -T fields -e frame.number -e ip.ttl -e icmp.type
68  12  8
69  64  11
71  13  8
72  64  0
```

## Parse Bluetooth HCI Logs (BTSnoop)

Extract remote device MAC (`BD_ADDR`) and name from Bluetooth HCI `Remote Name Request Complete` events (`0x07`):

```text
$ tshark -r capture.bin -Y "bthci_evt.code == 0x07" -V
BD_ADDR: SamsungE_b9:4f:c6 (0c:b3:19:b9:4f:c6)
Remote Name: GT-S7390G
```

## Convert a Raw Hex Frame Dump to PCAP (`text2pcap`)

Turn a text hexdump of an Ethernet frame into a `.pcap` readable by Wireshark and `tshark`:

```text
$ text2pcap frame.txt frame.pcap
Wrote packet of 342 bytes.
$ tshark -r frame.pcap -V | grep -i -A 2 "Authorization"
```
