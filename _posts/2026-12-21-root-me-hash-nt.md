---
title: "[Root-Me] Cryptography - Hash - NT"
date: 2026-12-21 10:25:00 +0100
categories: [Cryptography, Root-Me]
tags: [root-me, cryptography, hash, ntlm, nt, md4, windows, hashcat, john]
image:
  path: /assets/post/root-me/icon.svg
  alt: Root-Me Logo
---

A write-up for the **Hash - NT** challenge from [Root-Me](https://www.root-me.org/en/Challenges/Cryptanalysis/Hash-NT) (Cryptography / Cryptanalysis category).

## Hash - NT

**Goal**  
We are given a Windows `LM:NT` hash pair:

```text
aad3b435b51404eeaad3b435b51404ee:b4f79698831d92b61f886438e36c0c52
```

The left side (`aad3b435b51404eeaad3b435b51404ee`) is the empty LM hash placeholder used by modern Windows systems when LM hashing is disabled. The right side (`b4f79698831d92b61f886438e36c0c52`) is the **NT hash**, computed simply as:

```text
NT(password) = MD4(UTF-16LE(password))
```

Our goal is to recover the plaintext password corresponding to this NT hash.

**Tools used**
- `hashcat` (mode `1000` for NTLM / NT hash)
- `john` (`--format=NT`)
- Online lookup databases *(alternative)*

**Solution**

1. **Isolate the NT hash**

   Extract the second half after the colon into `nt.hash`:

   ```text
   $ echo "b4f79698831d92b61f886438e36c0c52" > nt.hash
   ```

2. **Crack the NT hash with Hashcat**

   Run Hashcat in NTLM mode (`-m 1000`) against `rockyou.txt`:

   ```text
   $ hashcat -m 1000 -a 0 nt.hash /usr/share/wordlists/rockyou.txt
   b4f79698831d92b61f886438e36c0c52:iloveyou99!
   ```

   Because NT hashes are raw unsalted MD4 digests, Hashcat evaluates billions of candidates per second and finds `iloveyou99!` almost instantaneously.

## Alternative Solutions

- **John the Ripper**:
  ```text
  $ john --format=NT --wordlist=/usr/share/wordlists/rockyou.txt nt.hash
  $ john --format=NT --show nt.hash
  ?:iloveyou99!
  ```
- **Online rainbow/lookup tables**: Submitting `b4f79698831d92b61f886438e36c0c52` to [Hashes.com](https://hashes.com/en/decrypt/hash) or [CrackStation](https://crackstation.net/) returns `iloveyou99!` immediately.
- **Verify locally with Python**:
  ```python
  import hashlib

  # Note: OpenSSL 3 disables legacy MD4 unless using pycryptodome or passlib:
  # from Crypto.Hash import MD4
  # print(MD4.new("iloveyou99!".encode("utf-16le")).hexdigest())
  # b4f79698831d92b61f886438e36c0c52
  ```

## Security Notes

- Unlike LM hashes, NT hashes preserve case and support passwords longer than 14 characters — **however**, because they are unsalted MD4 digests, they are still extremely fast to crack offline and are directly usable in **Pass-the-Hash (PtH)** attacks on Windows networks.

## Flag

> `iloveyou99!`
{: .prompt-tip }
