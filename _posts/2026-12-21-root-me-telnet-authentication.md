---
title: "[Root-Me] Network - TELNET - authentication"
date: 2026-12-21 11:05:00 +0100
categories: [Network, Root-Me]
tags: [root-me, network, telnet, pcap, wireshark, tshark, tcp-stream]
image:
  path: /assets/post/root-me/icon.svg
  alt: Root-Me Logo
---

A write-up for the **TELNET - authentication** challenge from [Root-Me](https://www.root-me.org/en/Challenges/Network/TELNET-authentication) (Network category).

## TELNET - authentication

**Goal**  
We are given a packet capture (`ch2.pcap`) containing an interactive **Telnet (TCP port 23)** login session. Like FTP, Telnet sends everything in cleartext — with one twist: interactive Telnet typically sends **each keystroke in its own TCP packet**, and the server echoes characters back (except during password entry). Our goal is to reassemble the TCP stream and recover the user's password.

**Tools used**
- `tshark` / `Wireshark` — reassemble TCP streams and inspect Telnet data
- `python3` (`scapy`) *(alternative)*

**Solution**

1. **List TCP conversations in the capture**

   ```text
   $ tshark -r ch2.pcap -q -z conv,tcp
   ```

2. **Reassemble the Telnet TCP stream**

   Because each character is split across separate packets, `strings` alone will not show the password cleanly. Reassembling the TCP stream with `tshark -z follow,tcp,ascii,0` (or **Follow → TCP Stream** in Wireshark) reconstructs the full interactive session:

   ```text
   $ tshark -r ch2.pcap -q -z follow,tcp,ascii,0
   ...
   login: ffakke
   Password:
   user
   Last login: ...
   ```

   Note that when characters are echoed by the Telnet server, typed letters before the password prompt often appear **doubled** (client sends `f`, server echoes `f`). At the `Password:` prompt, remote echo is turned off, so the client's keystrokes appear once in sequence: **`user`**.

## Alternative Solutions

- **Wireshark GUI**: Open `ch2.pcap`, apply the display filter `telnet`, right-click a Telnet packet, and click **Follow → TCP Stream**. Use the *Show data as* / direction dropdown (Client → Server only) to eliminate server echoes completely and read the exact keystrokes typed by the client!
- **Filter client-to-server Telnet data in `tshark`**:
  ```text
  $ tshark -r ch2.pcap -Y "telnet.data && tcp.dstport == 23" -T fields -e telnet.data | tr -d '\n'
  ```
- **Python (`scapy`) extracting client-to-server payloads**:
  ```python
  from scapy.all import rdpcap, TCP, Raw

  chars = []
  for pkt in rdpcap("ch2.pcap"):
      if pkt.haslayer(TCP) and pkt[TCP].dport == 23 and pkt.haslayer(Raw):
          data = pkt[Raw].load
          if not data.startswith(b"\xff"):  # skip Telnet IAC negotiation bytes
              chars.append(data.decode(errors="ignore"))
  print("".join(chars))
  ```

## Security Notes

- Telnet transmits credentials and entire shell sessions unencrypted. Always disable Telnet in favor of **SSH** (port 22) with key-based authentication.

## Flag

> `user`
{: .prompt-tip }
