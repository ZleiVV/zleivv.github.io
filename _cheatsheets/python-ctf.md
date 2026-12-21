---
title: Python CTF One-Liners
domain: Scripting
icon: fab fa-python
description: Quick Python 3 recipes for decoding, hashing, brute-forcing byte shifts, HTTP, and PCAP parsing.
order: 18
---

[← Back to Cheatsheets](/cheatsheets/)

## Hex & Base64 Decoding

Convert hex strings or Base64 tokens in one line:

```text
$ python3 -c 'print(bytes.fromhex("4c6520666c6167").decode())'
Le flag

$ python3 -c 'import base64; print(base64.b64decode("Y29uZmk6ZGVudGlhbA==").decode())'
confi:dential
```

## URL-Decode & Charcode Arrays

Unwrap percent-encoding (`%XX` / `%25XX`) and decimal ASCII code lists:

```text
$ python3 -c 'from urllib.parse import unquote; print(unquote("%63%70%61%73"))'
cpas

$ python3 -c 'print("".join(chr(n) for n in [104,68,117,102,106,100,107,105,49,53,54]))'
hDufjdki156
```

## UUdecode Without `sharutils`

Decode a UUencoded line using Python's built-in `binascii` module:

```text
$ python3 -c 'import binascii; print(binascii.a2b_uu(b"B5F5R>2!S:6UP;&4@.RD*4$%34R`](%5,5%)!4TE-4$Q%").decode())'
Very simple ;)
PASS = ULTRASIMPLE
```

## Compute MD5 / SHA-1 / SHA-256 Digests

Hash strings cleanly with `hashlib` (no accidental trailing newline):

```text
$ python3 -c 'import hashlib; print(hashlib.sha1(b"4dM1n").hexdigest())'
a7c9d5a37201c08c5b7b156173bea5ec2063edf9
```

## Brute-Force All 256 Byte Shifts (ASCII Shift Cipher)

Test every byte offset modulo 256 and print purely printable candidates:

```text
$ python3 -c '
data = open("ch7.bin", "rb").read()
for k in range(256):
    out = bytes((b - k) % 256 for b in data)
    if all(32 <= b <= 126 for b in out):
        print(f"-{k}:", out.decode())
'
-10: Bravo! Tu peux valider avec le pass Yolaihu
```

## Cisco Type 7 Password Decoder

Decode Cisco IOS `password 7` Vigenère-XOR strings locally:

```text
$ python3 -c '
KEY = "dsfd;kfoA,.iyewrkldJKDHSUBsgvca69834ncxv9873254k;fg87"
enc = "094F471A1A0A"
i, raw = int(enc[:2]), bytes.fromhex(enc[2:])
print("".join(chr(b ^ ord(KEY[(i + j) % len(KEY)])) for j, b in enumerate(raw)))
'
```

## Quick HTTP Request with Custom Headers (`urllib`)

Send custom headers (`User-Agent`, `X-Forwarded-For`) with zero third-party dependencies:

```text
$ python3 -c '
import urllib.request
req = urllib.request.Request("http://target.local/", headers={"X-Forwarded-For": "192.168.1.2"})
print(urllib.request.urlopen(req).read().decode())
'
```

## Extract Payloads from a PCAP (`scapy`)

Quickly scan raw packet payloads for a keyword such as `PASS`:

```text
$ python3 -c '
from scapy.all import rdpcap, Raw
for p in rdpcap("ch1.pcap"):
    if p.haslayer(Raw) and b"PASS" in p[Raw].load:
        print(p[Raw].load.decode(errors="ignore").strip())
'
PASS cdts3500
```
