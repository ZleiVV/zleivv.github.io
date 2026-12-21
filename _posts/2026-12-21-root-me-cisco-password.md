---
title: "[Root-Me] Network - CISCO - password"
date: 2026-12-21 11:25:00 +0100
categories: [Network, Root-Me]
tags: [root-me, network, cisco, ios, type-7, type-5, md5crypt, hashcat, python]
image:
  path: /assets/post/root-me/icon.svg
  alt: Root-Me Logo
---

A write-up for the **CISCO - password** challenge from [Root-Me](https://www.root-me.org/en/Challenges/Network/CISCO-password) (Network category).

## CISCO - password

**Goal**  
We are given a Cisco IOS router configuration dump (`ch9.txt`) containing several protected credentials:
- An **`enable secret 5`** hash (Cisco Type 5 = salted MD5-crypt: `$1$p8Y6$MCdRLBzuGlfOs9S.hXOp0.`)
- Three **`password 7`** strings (Cisco Type 7 = reversible Vigenère XOR obfuscation!) for users `hub`, `admin`, and `guest`.

Our goal is to recover the **`Enable`** password.

**Tools used**
- `python3` — decrypt Cisco Type 7 passwords and verify the Type 5 MD5-crypt hash
- `hashcat` (`-m 500`) / `john` (`--format=md5crypt`) *(alternatives)*

**Solution**

1. **Inspect the Cisco configuration file**

   Scanning `ch9.txt` reveals both Type 5 and Type 7 secrets:

   ```text
   $ grep -iE "secret|password" ch9.txt
   enable secret 5 $1$p8Y6$MCdRLBzuGlfOs9S.hXOp0.
   username hub password 7 ...
   username admin password 7 ...
   username guest password 7 ...
   ```

   Attempting to brute-force the salted MD5-crypt hash (`$1$...`) blindly with a generic wordlist fails because the password follows a custom naming convention — which is leaked by the weak **Type 7** passwords!

2. **Decrypt the Cisco Type 7 passwords**

   Cisco Type 7 is **not** real encryption: the first two digits are an index into a fixed 53-byte Vigenère key (`dsfd;kfoA,.iyewrkldJKDHSUBsgvca69834ncxv9873254k;fg87`), and each subsequent hex byte pair is XORed with that key. Decrypting them in Python immediately exposes the other users' passwords:

   ```python
   KEY = "dsfd;kfoA,.iyewrkldJKDHSUBsgvca69834ncxv9873254k;fg87"

   def decrypt_cisco_type7(enc: str) -> str:
       idx = int(enc[:2])
       raw = bytes.fromhex(enc[2:])
       return "".join(chr(b ^ ord(KEY[(idx + i) % len(KEY)])) for i, b in enumerate(raw))
   ```

   Decoding the three Type 7 passwords in `ch9.txt` reveals:
   - `hub` → **`6sK0_hub`**
   - `admin` → **`6sK0_admin`**
   - `guest` → **`6sK0_guest`**

3. **Deduce and verify the `enable` password**

   All three accounts share the exact same prefix pattern: `6sK0_<role>`. Following that pattern, the `enable` secret is almost certainly **`6sK0_enable`**.

   Verify it directly against the MD5-crypt hash `$1$p8Y6$MCdRLBzuGlfOs9S.hXOp0.` using `openssl` (or `john` / `hashcat`):

   ```text
   $ openssl passwd -1 -salt p8Y6 "6sK0_enable"
   $1$p8Y6$MCdRLBzuGlfOs9S.hXOp0.
   ```

   Exact match!

## Alternative Solutions

- **Targeted wordlist / Hashcat verification**: Put `6sK0_enable` (and any variations) in a mini wordlist and verify with Hashcat mode `-m 500` (md5crypt, Cisco-IOS `$1$`):
  ```text
  $ echo '$1$p8Y6$MCdRLBzuGlfOs9S.hXOp0.' > cisco.hash
  $ echo '6sK0_enable' > candidates.txt
  $ hashcat -m 500 cisco.hash candidates.txt
  ```
- **John the Ripper with a custom rule**: If you didn't want to guess manually, prepend `6sK0_` to a small list of Cisco keywords (`enable`, `cisco`, `root`, `router`) using John's `--format=md5crypt`.
- **Online Cisco Type 7 decoder**: Websites such as [ifm.net.nz Cisco Password Cracker](https://www.ifm.net.nz/cookbooks/passwordcracker.html) or CyberChef's **Cisco Type 7** operation decode the three Type 7 strings instantly in the browser.

## Security Notes

- **Cisco Type 7** (`service password-encryption`) is trivial obfuscation meant only to prevent shoulder-surfing — never treat it as cryptographic protection.
- Reusing a predictable password pattern (`6sK0_<username>`) across accounts collapses the security of stronger hashes (like Type 5 / Type 8 / Type 9) as soon as a single weak credential is recovered.

## Flag

> `6sK0_enable`
{: .prompt-tip }
