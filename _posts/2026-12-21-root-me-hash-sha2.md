---
title: "[Root-Me] Cryptography - Hash - SHA-2"
date: 2026-12-21 10:30:00 +0100
categories: [Cryptography, Root-Me]
tags: [root-me, cryptography, hash, sha256, sha1, hashcat, python]
image:
  path: /assets/post/root-me/icon.svg
  alt: Root-Me Logo
---

A write-up for the **Hash - SHA-2** challenge from [Root-Me](https://www.root-me.org/en/Challenges/Cryptanalysis/Hash-SHA-2) (Cryptography / Cryptanalysis category).

## Hash - SHA-2

**Goal**  
The challenge tells us that a hash was intercepted during a session, that **transmission errors may have occurred**, and that standard hash identifiers fail to recognize it. We must:
1. Repair the corrupted hash.
2. Recover the original plaintext password.
3. Submit the **SHA-1** digest of that password as the flag.

Input provided:

```text
96719db60d8e3f498c98d94155e1296aac105ck4923290c89eeeb3ba26d3eef92
```

**Tools used**
- `wc` / `grep` — inspect hash length and invalid hexadecimal characters
- `hashcat` (mode `1400` for SHA-256) or `john` (`--format=Raw-SHA256`)
- `sha1sum` / `python3` — compute the final SHA-1 flag

**Solution**

1. **Inspect the corrupted string**

   Check the length and characters of the intercepted hash:

   ```text
   $ echo -n "96719db60d8e3f498c98d94155e1296aac105ck4923290c89eeeb3ba26d3eef92" | wc -c
   65

   $ echo -n "96719db60d8e3f498c98d94155e1296aac105ck4923290c89eeeb3ba26d3eef92" | grep -o '[^0-9a-f]'
   k
   ```

   A valid SHA-256 digest is **64 hexadecimal characters** (`0-9` and `a-f`). Our string is **65 characters** long and contains a single non-hex character: **`k`** right after `aac105c`.

2. **Clean the hash**

   Removing the stray `k` produces a valid 64-character SHA-256 hash:

   ```text
   96719db60d8e3f498c98d94155e1296aac105c4923290c89eeeb3ba26d3eef92
   ```

3. **Crack the SHA-256 hash**

   Save the repaired hash to `sha256.hash` and crack it with Hashcat (`-m 1400`):

   ```text
   $ echo "96719db60d8e3f498c98d94155e1296aac105c4923290c89eeeb3ba26d3eef92" > sha256.hash
   $ hashcat -m 1400 -a 0 sha256.hash /usr/share/wordlists/rockyou.txt
   96719db60d8e3f498c98d94155e1296aac105c4923290c89eeeb3ba26d3eef92:4dM1n
   ```

   The recovered plaintext password is **`4dM1n`**.

4. **Compute the SHA-1 flag**

   Do not forget the final instruction: the validation flag is the **SHA-1** of `4dM1n` (without a trailing newline!):

   ```text
   $ printf "4dM1n" | sha1sum
   a7c9d5a37201c08c5b7b156173bea5ec2063edf9  -
   ```

## Alternative Solutions

- **End-to-end Python script** (clean, verify SHA-256, compute SHA-1):
  ```python
  import hashlib, re

  raw = "96719db60d8e3f498c98d94155e1296aac105ck4923290c89eeeb3ba26d3eef92"
  clean = re.sub(r"[^0-9a-f]", "", raw)
  assert len(clean) == 64

  candidate = "4dM1n"
  assert hashlib.sha256(candidate.encode()).hexdigest() == clean
  print("SHA-1 flag:", hashlib.sha1(candidate.encode()).hexdigest())
  ```
- **John the Ripper + `openssl`**:
  ```text
  $ john --format=Raw-SHA256 --wordlist=/usr/share/wordlists/rockyou.txt sha256.hash
  $ printf "4dM1n" | openssl sha1
  ```
- **Online lookup + CyberChef**: Look up the cleaned SHA-256 on [MD5Decrypt SHA-256](https://md5decrypt.net/en/Sha256/) or [CrackStation](https://crackstation.net/) to get `4dM1n`, then apply the **SHA1** recipe in CyberChef.

## Key Takeaways

- Always inspect length and character set (`[0-9a-f]`) when a hash fails automated identification:
  - MD5 / NT / LM: **32 hex chars** (128 bits)
  - SHA-1: **40 hex chars** (160 bits)
  - SHA-256: **64 hex chars** (256 bits)
  - SHA-512: **128 hex chars** (512 bits)
- Always use `printf` or `echo -n` when hashing strings in the shell — `echo "4dM1n" | sha1sum` hashes `4dM1n\n` and gives the wrong digest!

## Flag

> `a7c9d5a37201c08c5b7b156173bea5ec2063edf9`
{: .prompt-tip }
