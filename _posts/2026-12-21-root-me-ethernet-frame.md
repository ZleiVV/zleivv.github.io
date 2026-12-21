---
title: "[Root-Me] Network - ETHERNET - frame"
date: 2026-12-21 11:10:00 +0100
categories: [Network, Root-Me]
tags: [root-me, network, ethernet, http, basic-auth, base64, hex, text2pcap]
image:
  path: /assets/post/root-me/icon.svg
  alt: Root-Me Logo
---

A write-up for the **ETHERNET - frame** challenge from [Root-Me](https://www.root-me.org/en/Challenges/Network/ETHERNET-frame) (Network category).

## ETHERNET - frame

**Goal**  
Instead of a `.pcap` file, this challenge gives us a raw **hexadecimal dump of a single Ethernet frame** (`ch12.txt`) and asks us to recover the *"supposed to be confidential data"* inside it.

**Tools used**
- `xxd` / `strings` — convert raw hex bytes into ASCII
- `base64` — decode HTTP Basic Authentication credentials
- `text2pcap` + `Wireshark` / `python3` *(alternatives)*

**Solution**

1. **Inspect the raw Ethernet frame dump**

   Opening `ch12.txt` shows a formatted hex dump starting with the 14-byte Ethernet header (destination MAC, source MAC, EtherType `0x0800` for IPv4), followed by the IPv4 header, TCP header, and application payload.

2. **Convert the hex bytes to ASCII**

   Using `xxd -r` (or stripping whitespace/offsets and piping to `xxd -r -p | strings`), we reveal the embedded HTTP request inside the TCP payload:

   ```text
   $ xxd -r -p ch12.txt | strings
   GET /... HTTP/1.1
   Host: ...
   Authorization: Basic Y29uZmk6ZGVudGlhbA==
   ...
   ```

   Look at the `Authorization: Basic` header: HTTP Basic Authentication simply encodes `username:password` with **Base64** (not encryption!).

3. **Decode the Base64 credential string**

   ```text
   $ echo "Y29uZmk6ZGVudGlhbA==" | base64 -d && echo
   confi:dential
   ```

   The full decoded string `confi:dential` is the flag.

## Alternative Solutions

- **Convert the text dump into a real PCAP with `text2pcap`**: Wireshark ships with `text2pcap`, which turns hex dumps into `.pcap` files so Wireshark's full protocol dissectors automatically parse the Ethernet, IP, TCP, and HTTP headers (and even decode `Authorization: Basic` for you!):
  ```text
  $ text2pcap ch12.txt frame.pcap
  $ tshark -r frame.pcap -V | grep -A 3 "Authorization"
  ```
- **Python one-liner**:
  ```python
  import base64, re

  raw = bytes.fromhex(re.sub(r"[^0-9a-fA-F]", "", open("ch12.txt").read()))
  m = re.search(rb"Authorization: Basic ([A-Za-z0-9+/=]+)", raw)
  print(base64.b64decode(m.group(1)).decode())
  # confi:dential
  ```
- **CyberChef**: Paste the hex frame into CyberChef and chain **From Hex** → inspect the `Authorization: Basic` value → **From Base64**.

## Key Takeaways

- **HTTP Basic Auth over unencrypted HTTP** provides zero confidentiality: Base64 is a trivial reversible encoding, not encryption.
- `text2pcap` is an invaluable tool whenever a CTF provides raw packet bytes as text instead of a `.pcap` file.

## Flag

> `confi:dential`
{: .prompt-tip }
