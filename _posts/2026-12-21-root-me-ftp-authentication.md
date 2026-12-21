---
title: "[Root-Me] Network - FTP - authentication"
date: 2026-12-21 11:00:00 +0100
categories: [Network, Root-Me]
tags: [root-me, network, ftp, pcap, wireshark, tshark, cleartext]
image:
  path: /assets/post/root-me/icon.svg
  alt: Root-Me Logo
---

A write-up for the **FTP - authentication** challenge from [Root-Me](https://www.root-me.org/en/Challenges/Network/FTP-authentication) (Network category).

## FTP - authentication

**Goal**  
We are given a packet capture (`ch1.pcap`) recording an authenticated FTP file transfer. Because classic **FTP (File Transfer Protocol, TCP port 21)** transmits all control commands — including `USER` and `PASS` — in cleartext without TLS encryption, our goal is to inspect the capture and recover the user's password.

**Tools used**
- `tshark` — CLI packet analyzer from the Wireshark suite
- `Wireshark` / `strings` / `scapy` *(alternatives)*

**Solution**

1. **Inspect protocols present in the capture**

   Before diving into individual packets, check the protocol hierarchy:

   ```text
   $ tshark -r ch1.pcap -q -z io,phs
   eth
     ip
       tcp
         ftp
         ftp-data
   ```

2. **Filter FTP control traffic**

   Use display filter `-Y ftp` (and optionally narrow down to authentication commands `USER` / `PASS`):

   ```text
   $ tshark -r ch1.pcap -Y "ftp.request.command == USER || ftp.request.command == PASS"
    7  2.104112 10.20.144.150 -> 10.20.144.151 FTP Request: USER ...
   11  7.639420 10.20.144.150 -> 10.20.144.151 FTP Request: PASS cdts3500
   ```

   Packet 11 directly exposes the cleartext password: **`cdts3500`**.

## Alternative Solutions

- **Wireshark GUI**: Open `ch1.pcap` in Wireshark, type `ftp` in the display filter bar, right-click any FTP packet, and choose **Follow → TCP Stream** to view the complete interactive FTP control session in order.
- **Quick `strings` grep** (fastest when a protocol is cleartext and unfragmented):
  ```text
  $ strings ch1.pcap | grep -E "^(USER|PASS) "
  PASS cdts3500
  ```
- **Reconstruct the FTP control stream in `tshark`**:
  ```text
  $ tshark -r ch1.pcap -q -z follow,tcp,ascii,0
  ```
- **Python (`scapy`)**:
  ```python
  from scapy.all import rdpcap, Raw

  for pkt in rdpcap("ch1.pcap"):
      if pkt.haslayer(Raw):
          payload = pkt[Raw].load.decode(errors="ignore")
          if "PASS " in payload:
              print(payload.strip())
  ```

## Security Notes

- Plain FTP exposes credentials and transferred files to anyone able to sniff traffic on the network path. Replace it with **SFTP** (over SSH, port 22) or **FTPS** (FTP over TLS).

## Flag

> `cdts3500`
{: .prompt-tip }
