---
title: "[Root-Me] Cryptography - Hash - LM"
date: 2026-12-21 10:15:00 +0100
categories: [Cryptography, Root-Me]
tags: [root-me, cryptography, hash, lm, windows, hashcat, john, cracking]
image:
  path: /assets/post/root-me/icon.svg
  alt: Root-Me Logo
---

A write-up for the **Hash - LM** challenge from [Root-Me](https://www.root-me.org/en/Challenges/Cryptanalysis/Hash-LM) (Cryptography / Cryptanalysis category).

## Hash - LM

**Goal**  
We are given a Windows credential line extracted with Impacket's `secretsdump`:

```text
Administrator:500:d3bf255c530633b9aad3b435b51404ee:31d6cfe0d16ae931b73c59d7e0c089c0:::
```

Our goal is to recover the Administrator password from the **LM (LAN Manager) hash** (`d3bf255c530633b9aad3b435b51404ee`). The challenge specifies that the flag should be submitted in **lowercase**.

**Why LM hashes are fatally weak**
- Passwords are **converted to uppercase** before hashing (eliminating case entropy).
- Passwords are padded/truncated to 14 bytes and split into **two independent 7-character halves**, each DES-encrypted separately with the fixed string `KGS!@#$%`.
- Notice the second half of our LM hash: `aad3b435b51404ee`. That is the well-known LM hash of a 7-byte null block — meaning the password is **at most 7 characters long**!
- Because LM is unsalted and split into 7-character uppercase halves, cracking it with Hashcat, John the Ripper, or rainbow tables takes seconds.

**Tools used**
- `hashcat` (mode `3000` for LM)
- `john` (`--format=LM`)
- Online rainbow/lookup databases *(alternative)*

**Solution**

1. **Extract the LM hash**

   In `secretsdump` output (`user:RID:LM_HASH:NT_HASH:::`), field 3 is the LM hash (`d3bf255c530633b9aad3b435b51404ee`) and field 4 is the empty NT hash (`31d6cfe0d16ae931b73c59d7e0c089c0`). Save the LM hash to a file:

   ```text
   $ echo "d3bf255c530633b9aad3b435b51404ee" > lm.hash
   ```

2. **Crack the LM hash with Hashcat**

   Use Hashcat mode `-m 3000` (LM) with a wordlist such as `rockyou.txt` (or a rule/hybrid attack if needed):

   ```text
   $ hashcat -m 3000 -a 0 lm.hash /usr/share/wordlists/rockyou.txt
   d3bf255c530633b9aad3b435b51404ee:ADMIN!!
   ```

   Hashcat recovers `ADMIN!!` (always uppercase because LM hashes are case-insensitive). Following the challenge instructions to submit the flag in lowercase gives `admin!!`.

## Alternative Solutions

- **John the Ripper**:
  ```text
  $ john --format=LM --wordlist=/usr/share/wordlists/rockyou.txt lm.hash
  $ john --format=LM --show lm.hash
  ?:ADMIN!!
  ```
- **Mask / Hybrid attack (no wordlist needed for suffixes)**: Because we already know the password is at most 7 characters (thanks to `aad3b435b51404ee` in the second half), a hybrid wordlist + 2-symbol mask (`-a 6`) finds `ADMIN!!` even if it isn't verbatim in a smaller dictionary:
  ```text
  $ hashcat -m 3000 -a 6 lm.hash common_words.txt '?s?s'
  ```
- **Online hash lookup**: Services like [CrackStation](https://crackstation.net/) or [Hashes.com](https://hashes.com/en/decrypt/hash) resolve `d3bf255c530633b9aad3b435b51404ee` instantly via precomputed LM rainbow tables.

## Security Notes

- Microsoft disabled LM hash storage by default starting in Windows Vista / Server 2008 (`NoLMHash` registry policy). Always ensure legacy LM hashing is disabled in Active Directory environments.

## Flag

> `admin!!`
{: .prompt-tip }
