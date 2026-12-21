---
title: "[Root-Me] Cryptography - Shift cipher"
date: 2026-12-21 10:35:00 +0100
categories: [Cryptography, Root-Me]
tags: [root-me, cryptography, caesar, shift-cipher, ascii, python, brute-force]
image:
  path: /assets/post/root-me/icon.svg
  alt: Root-Me Logo
---

A write-up for the **Shift cipher** challenge from [Root-Me](https://www.root-me.org/en/Challenges/Cryptanalysis/Shift-cipher) (Cryptography / Cryptanalysis category).

## Shift cipher

**Goal**  
We are given a binary/text file (`ch7.bin`) along with the hint: *"keep on turning."* Unlike a classic Caesar cipher that only rotates alphabetic letters `A-Z` (modulo 26), this challenge shifts **every raw byte value** across the full byte/ASCII range (modulo 256). Our goal is to test all possible byte offsets and recover the hidden password.

**Tools used**
- `xxd` — inspect the exact raw bytes of `ch7.bin`
- `python3` — brute-force all 256 possible byte shifts
- `dCode` / `CyberChef` *(alternatives)*

**Solution**

1. **Inspect the raw bytes**

   Because some shifted bytes exceed `0x7e` (`~`), viewing `ch7.bin` directly in a terminal can hide or garble characters (such as `0x7f` DEL or `0x80`/`0x82`). Inspect it with `xxd`:

   ```text
   $ xxd ch7.bin
   00000000: 4c7c 6b80 792b 2a5e 7f2a 7a6f 7f82 2a80  L|k.y+*^.*zo..*.
   00000010: 6b76 736e 6f7c 2a6b 806f 6d2a 766f 2a7a  kvsno|*k.om*vo*z
   00000020: 6b7d 7d2a 6379 766b 7372 7f              k}}*cyvksr.
   ```

   Notice how `0x2a` (`*`) repeats cleanly at regular word-spacing intervals — a huge clue! In ASCII, a space is `0x20` (`32`), and `*` is `0x2a` (`42`): `42 - 32 = 10`!

2. **Brute-force all 256 byte shifts in Python**

   Write a quick Python script that tries subtracting every shift `k` from `0` to `255` modulo `256` and prints candidates whose characters are all printable ASCII:

   ```python
   with open("ch7.bin", "rb") as f:
       data = f.read()

   for shift in range(256):
       decoded = bytes((b - shift) % 256 for b in data)
       if all(32 <= b <= 126 for b in decoded):
           print(f"Shift -{shift}: {decoded.decode('ascii')}")
   ```

   Running the script immediately reveals the exact plaintext at shift **`-10`**:

   ```text
   $ python3 solve.py
   Shift -10: Bravo! Tu peux valider avec le pass Yolaihu
   ```

## Alternative Solutions

- **Frequency / Space-byte shortcut**: Instead of brute-forcing all 256 keys, find the most frequent byte in `ch7.bin` (`0x2a` = `42`) and assume it encrypts the ASCII space (`0x20` = `32`). The shift is immediately `42 - 32 = 10`, and decoding in one line confirms it:
  ```python
  data = open("ch7.bin", "rb").read()
  print(bytes((b - 10) % 256 for b in data).decode())
  ```
- **CyberChef**: Load `ch7.bin` into CyberChef and apply the **SUB** operation with key `0a` (hex for 10) to subtract `10` from every byte.
- **dCode**: Upload or paste the raw content into [dCode's ASCII Shift / ROT-N tool](https://www.dcode.fr/ascii-shift-cipher) and inspect the shift `-10` result.

## Key Takeaways

- If a classic `A-Z` Caesar decoder outputs garbage or skips punctuation/spaces, check whether the cipher operates on **full ASCII / raw bytes (`mod 256`)** instead of just letters (`mod 26`).
- Always inspect cipher files with `xxd` or `hexdump` rather than `cat` alone so non-printable bytes (`0x7f`–`0xff`) don't get silently dropped.

## Flag

> `Yolaihu`
{: .prompt-tip }
