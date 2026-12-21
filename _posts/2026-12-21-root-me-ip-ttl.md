---
title: "[Root-Me] Network - IP - Time To Live"
date: 2026-12-21 11:30:00 +0100
categories: [Network, Root-Me]
tags: [root-me, network, ip, ttl, icmp, traceroute, pcap, wireshark, tshark]
image:
  path: /assets/post/root-me/icon.svg
  alt: Root-Me Logo
---

A write-up for the **IP - Time To Live** challenge from [Root-Me](https://www.root-me.org/en/Challenges/Network/IP-Time-To-Live) (Network category).

## IP - Time To Live

**Goal**  
We are given a packet capture (`ch13.pcap`) recording an ICMP exchange and asked: *"Find the TTL used to reach the targeted host in this ICMP exchange."*

**How IP TTL and `traceroute` work**  
Every IPv4 packet includes a **Time To Live (TTL)** field (1 byte, 0–255). Each router along the path decrements the TTL by 1; if it hits 0 before reaching the destination, the router drops the packet and replies with an **ICMP Time-to-live exceeded** (Type 11, Code 0) error. `traceroute` exploits this by sending probes starting at `TTL = 1`, then `TTL = 2`, `TTL = 3`, and so on, until the probe finally reaches the destination and receives an **ICMP Echo Reply** (Type 0) instead of a TTL exceeded error.

**Tools used**
- `tshark` — display frame numbers, IP TTL values, and ICMP types
- `Wireshark` / `python3` (`scapy`) *(alternatives)*

**Solution**

1. **Inspect ICMP packets and their IPv4 TTL values**

   Use `tshark` to print frame number, source/destination IP, IPv4 TTL (`ip.ttl`), and ICMP type (`icmp.type` — `8` = Echo Request, `11` = Time-to-live exceeded, `0` = Echo Reply):

   ```text
   $ tshark -r ch13.pcap -Y icmp -T fields -e frame.number -e ip.src -e ip.dst -e ip.ttl -e icmp.type | tail -n 10
   ...
   68  ...  ...  12   8
   69  ...  ...  ...  11   # Time-to-live exceeded (TTL 12 expired one hop short)
   71  ...  ...  13   8    # Echo Request with TTL = 13
   72  ...  ...  ...  0    # Echo Reply! Target reached!
   ```

   We observe that requests with `TTL = 1` through `TTL = 12` all trigger ICMP Type 11 (`Time-to-live exceeded`) errors from intermediate routers. Starting at **packet 71**, the ICMP Echo Request sent with **`TTL = 13`** finally reaches the destination host and elicits an **ICMP Echo Reply** (no more TTL exceeded errors).

## Alternative Solutions

- **Wireshark GUI**: Open `ch13.pcap`, filter by `icmp`, and scroll down until the `Time-to-live exceeded` responses stop and `Echo (ping) reply` appears. Click the matching Echo Request (packet 71), expand **Internet Protocol Version 4**, and read `Time to Live: 13`.
- **Direct `tshark` filter for the first answered Echo Request**:
  ```text
  $ tshark -r ch13.pcap -Y "icmp.type == 8" -T fields -e frame.number -e ip.ttl | sort -k2 -n | tail -n 5
  ```
- **Python (`scapy`)**:
  ```python
  from scapy.all import rdpcap, IP, ICMP

  for i, pkt in enumerate(rdpcap("ch13.pcap"), 1):
      if pkt.haslayer(ICMP) and pkt[ICMP].type in (0, 8, 11):
          print(f"#{i:02d} type={pkt[ICMP].type:2d} ttl={pkt[IP].ttl}")
  ```

## Key Takeaways

- Recognizing a `traceroute` pattern in a PCAP (incremental `ip.ttl` 1, 2, 3… paired with ICMP Type 11 replies) immediately tells you how many router hops separate source and destination.
- In `tshark`, `-T fields -e ip.ttl -e icmp.type` lets you spot the exact threshold packet in one command.

## Flag

> `13`
{: .prompt-tip }
