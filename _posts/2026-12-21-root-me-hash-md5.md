---
title: "[Root-Me] Cryptography - Hash - Message Digest 5"
date: 2026-12-21 10:20:00 +0100
categories: [Cryptography, Root-Me]
tags: [root-me, cryptography, hash, md5, hashcat, john, cracking]
image:
  path: /assets/post/root-me/icon.svg
  alt: Root-Me Logo
---

A write-up for the **Hash - Message Digest 5** challenge from [Root-Me](https://www.root-me.org/en/Challenges/Cryptanalysis/Hash-Message-Digest-5) (Cryptography / Cryptanalysis category).

## Hash - Message Digest 5

**Goal**  
The challenge references Ronald Rivest (inventor of MD5) and gives us a 32-character hexadecimal digest:

```text
7ecc19e1a0be36ba2c6f05d06b5d3058
```

Our goal is to recover the original plaintext string whose MD5 digest matches this value.

**Tools used**
- `hashid` — confirm the hash format (128-bit / 32 hex chars → MD5)
- `hashcat` (mode `0`) or `john` (`--format=Raw-MD5`)
- `md5sum` / `python3` — verify the recovered plaintext locally

**Solution**

1. **Identify the hash**

   A 32-character hexadecimal string corresponds to a 128-bit digest — most commonly MD5 (or NTLM/MD4):

   ```text
   $ hashid '7ecc19e1a0be36ba2c6f05d06b5d3058'
   [+] MD2
   [+] MD5
   [+] MD4
   ```

2. **Crack the MD5 hash with Hashcat**

   Save the hash into `md5.hash` and run a dictionary attack (`-m 0` for raw MD5):

   ```text
   $ echo "7ecc19e1a0be36ba2c6f05d06b5d3058" > md5.hash
   $ hashcat -m 0 -a 0 md5.hash /usr/share/wordlists/rockyou.txt
   7ecc19e1a0be36ba2c6f05d06b5d3058:weak
   ```

3. **Verify the result**

   Recompute the MD5 hash of `weak` (without a trailing newline via `printf` or `echo -n`):

   ```text
   $ echo -n "weak" | md5sum
   7ecc19e1a0be36ba2c6f05d06b5d3058  -
   ```

## Alternative Solutions

- **John the Ripper**:
  ```text
  $ john --format=Raw-MD5 --wordlist=/usr/share/wordlists/rockyou.txt md5.hash
  $ john --format=Raw-MD5 --show md5.hash
  ?:weak
  ```
- **Pure-Python wordlist cracker**:
  ```python
  import hashlib

  target = "7ecc19e1a0be36ba2c6f05d06b5d3058"
  with open("/usr/share/wordlists/rockyou.txt", errors="ignore") as f:
      for line in f:
          word = line.strip()
          if hashlib.md5(word.encode()).hexdigest() == target:
              print("Found:", word)
              break
  ```
- **Online lookup databases**: Unsalted MD5 hashes of common English words are already precomputed in [CrackStation](https://crackstation.net/) and [MD5Decrypt](https://md5decrypt.net/en/).

## Security Notes

- Never use unsalted MD5 for password storage: it is extremely fast to compute on modern GPUs (tens of billions of hashes per second) and trivially broken by rainbow tables. Use slow, salted, memory-hard KDFs like **Argon2id**, **scrypt**, or **bcrypt**.

## Flag

> `weak`
{: .prompt-tip }
