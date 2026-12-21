---
title: "[Root-Me] Cryptography - Encoding - UU"
date: 2026-12-21 10:10:00 +0100
categories: [Cryptography, Root-Me]
tags: [root-me, cryptography, encoding, uuencode, uudecode, python]
image:
  path: /assets/post/root-me/icon.svg
  alt: Root-Me Logo
---

A write-up for the **Encoding - UU** challenge from [Root-Me](https://www.root-me.org/en/Challenges/Cryptanalysis/Encoding-UU) (Cryptography / Cryptanalysis category).

## Encoding - UU

**Goal**  
We are given a small text file (`ch1.txt`) containing a strange block of ASCII punctuation and uppercase letters. The challenge title hints directly at **UUencoding** (*Unix-to-Unix encoding*), a legacy binary-to-text encoding scheme originally used to transmit binary files over email and Usenet. Our goal is to decode the file and retrieve the validation password.

**Tools used**
- `file` — verify the file format
- `uudecode` (from the `sharutils` package) — native Unix decoder for UUencoded data
- `python3` *(alternative)* — decode UUencoded lines programmatically

**Solution**

1. **Inspect the file**

   Check the file type and raw contents:

   ```text
   $ file ch1.txt
   ch1.txt: uuencoded or xxencoded, ASCII text

   $ cat ch1.txt
   _=_
   _=_ Part 001 of 001 of file root-me_challenge_uudeview
   _=_

   begin 644 root-me_challenge_uudeview
   B5F5R>2!S:6UP;&4@.RD*4$%34R`](%5,5%)!4TE-4$Q%"@``
   `
   end
   ```

   The classic `begin <mode> <filename>` header and `end` footer confirm standard UUencoding.

2. **Decode with `uudecode`**

   Running `uudecode` automatically extracts the encoded payload into the filename declared in the `begin` header (`root-me_challenge_uudeview`):

   ```text
   $ uudecode ch1.txt
   $ cat root-me_challenge_uudeview
   Very simple ;)
   PASS = ULTRASIMPLE
   ```

   *(Note: If you want to write to stdout instead of creating a file on disk, use `uudecode -o - ch1.txt`.)*

## Alternative Solutions

- **Python (`binascii.a2b_uu`)**: Even without `sharutils` installed, Python's standard library decodes UUencoded lines directly:
  ```python
  import binascii

  line = b"B5F5R>2!S:6UP;&4@.RD*4$%34R`](%5,5%)!4TE-4$Q%"
  print(binascii.a2b_uu(line).decode())
  # Very simple ;)
  # PASS = ULTRASIMPLE
  ```
- **Perl one-liner** (available on most Linux systems):
  ```text
  $ perl -ne 'print unpack("u", $_) if /^[!-`]/ && !/^(begin|end|_=_)/' ch1.txt
  Very simple ;)
  PASS = ULTRASIMPLE
  ```
- **Online decoders**: Tools like [dCode UUencode](https://www.dcode.fr/uuencoding) or Browserling's UUdecode utility decode the block directly in the browser.

## Key Takeaways

- Always run `file` on unknown text blobs — `file` immediately recognizes UUencoded headers (`begin 644 ...`).
- Like Base64, UUencode packs 3 bytes (24 bits) into 4 printable 6-bit ASCII characters (offset by `0x20`), prefixing each line with a length character (`B` = 34 bytes here).

## Flag

> `ULTRASIMPLE`
{: .prompt-tip }
