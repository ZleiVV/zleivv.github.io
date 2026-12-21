---
title: "[Root-Me] Cryptography - Encoding - ASCII"
date: 2026-12-21 10:05:00 +0100
categories: [Cryptography, Root-Me]
tags: [root-me, cryptography, encoding, ascii, hex, xxd, python]
image:
  path: /assets/post/root-me/icon.svg
  alt: Root-Me Logo
---

A write-up for the **Encoding - ASCII** challenge from [Root-Me](https://www.root-me.org/en/Challenges/Cryptanalysis/Encoding-ASCII) (Cryptography / Cryptanalysis category).

## Encoding - ASCII

**Goal**  
We are given a text file (`ch8.txt`) containing a long string of characters restricted to `0-9` and `A-F`. The objective is to recognize the representation and decode it back into readable ASCII text to retrieve the flag.

**Tools used**
- `xxd` — convert hexadecimal strings into raw ASCII bytes
- `python3` / `CyberChef` *(alternatives)*

**Solution**

1. **Inspect the input file**

   Viewing `ch8.txt` shows an even-length string composed strictly of hexadecimal digits (`0-9`, `A-F`):

   ```text
   $ cat ch8.txt
   4C6520666C6167206465206365206368616C6C656E6765206573743A203261633337363438316165353436636436383964356239313237356433323465
   ```

   Each pair of hex digits represents one byte (for example, `0x4C` = `76` = `'L'`, `0x65` = `101` = `'e'`, `0x20` = `32` = `' '`). This is standard hexadecimal-encoded ASCII.

2. **Decode the hexadecimal string**

   Using `xxd -r -p` (reverse plain hex dump):

   ```text
   $ xxd -r -p ch8.txt && echo
   Le flag de ce challenge est: 2ac376481ae546cd689d5b91275d324e
   ```

## Alternative Solutions

- **Python one-liner**:
  ```python
  hex_str = "4C6520666C6167206465206365206368616C6C656E6765206573743A203261633337363438316165353436636436383964356239313237356433323465"
  print(bytes.fromhex(hex_str).decode("ascii"))
  ```
- **CyberChef**: Paste the hex string into [CyberChef](https://gchq.github.io/CyberChef/) and apply the **From Hex** operation (with delimiter set to `None` or `Auto`).
- **Bash / `printf`**: Convert each byte pair with `sed` and `printf`:
  ```text
  $ printf "$(sed 's/../\\x&/g' ch8.txt)\n"
  Le flag de ce challenge est: 2ac376481ae546cd689d5b91275d324e
  ```

## Key Takeaways

- **Encoding is not encryption**: Hexadecimal (Base16) requires no secret key and is trivially reversible.
- Recognizing common character sets (`[0-9a-fA-F]` of even length → Hex; `[A-Za-z0-9+/=]` → Base64) is an essential first step in CTF cryptanalysis.

## Flag

> `2ac376481ae546cd689d5b91275d324e`
{: .prompt-tip }
