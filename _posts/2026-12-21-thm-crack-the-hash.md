---
title: "[TryHackMe] Cryptography - Crack the hash"
date: 2026-12-21 15:00:00 +0100
categories: [Cryptography, TryHackMe]
tags: [tryhackme, cryptography, hash, hashcat, john, md5, sha1, sha256, bcrypt, ntlm, hmac]
image:
  path: /assets/post/thm/icon.png
  alt: TryHackMe Logo
---

A write-up for the **Crack the hash** challenge room from [TryHackMe](https://tryhackme.com/room/crackthehash) (Cryptography category).

## Crack the hash

**Goal**  
This room tests hash identification and offline password auditing across two progressive difficulty tiers:
- **Level 1**: 5 common unsalted and salted hashes (`MD5`, `SHA-1`, `SHA-256`, `bcrypt`, `MD4`).
- **Level 2**: 4 trickier digests requiring careful format/mode selection (`SHA-256`, `NTLM`, `sha512crypt`, and salted `HMAC-SHA1`).

Our goal is to identify each digest format, choose the right Hashcat mode or John format, and recover every plaintext answer.

**Tools used**
- `hashid` / `hash-identifier` / [Hashcat Example Hashes](https://hashcat.net/wiki/doku.php?id=example_hashes) — identify hash formats and modes
- `hashcat` — GPU/CPU hash auditing
- `john` (John the Ripper) — flexible alternative with automatic format detection
- Wordlist: `/usr/share/wordlists/rockyou.txt`

---

## Level 1

### 1. MD5 (`-m 0`)
- **Hash:** `48bb6e862e54f2a795ffc4e541caed4d` (32 hex chars → 128-bit MD5)

```text
$ hashcat -m 0 -a 0 hash1.txt /usr/share/wordlists/rockyou.txt
48bb6e862e54f2a795ffc4e541caed4d:easy
```

### 2. SHA-1 (`-m 100`)
- **Hash:** `CBFDAC6008F9CAB4083784CBD1874F76618D2A97` (40 hex chars → 160-bit SHA-1)

```text
$ hashcat -m 100 -a 0 hash2.txt /usr/share/wordlists/rockyou.txt
cbfdac6008f9cab4083784cbd1874f76618d2a97:password123
```

### 3. SHA-256 (`-m 1400`)
- **Hash:** `1C8BFE8F801D79745C4631D09FFF36C82AA37FC4CCE4FC946683D7B336B63032` (64 hex chars → 256-bit SHA-256)

```text
$ hashcat -m 1400 -a 0 hash3.txt /usr/share/wordlists/rockyou.txt
1c8bfe8f801d79745c4631d09fff36c82aa37fc4cce4fc946683d7b336b63032:letmein
```

### 4. bcrypt (`-m 3200`)
- **Hash:** `$2y$12$Dwt1BZj6pcyc3Dy1FWZ5ieeUznr71EeNkJkUlypTsgbX1H68wsRom`
- The `$2y$12$` prefix identifies **bcrypt** with cost factor `12` (`2^12 = 4096` rounds). Because bcrypt is intentionally slow, filtering `rockyou.txt` to short words (e.g. 4 characters, as hinted in the room) dramatically speeds up auditing:

```text
$ awk 'length($0) == 4' /usr/share/wordlists/rockyou.txt > rockyou_4.txt
$ hashcat -m 3200 -a 0 hash4.txt rockyou_4.txt
$2y$12$Dwt1BZj6pcyc3Dy1FWZ5ieeUznr71EeNkJkUlypTsgbX1H68wsRom:bleh
```

### 5. MD4 (`-m 900`)
- **Hash:** `279412f945939ba78ce0758d3fd83daa` (32 hex chars — fails as MD5, succeeds as **MD4**)

```text
$ hashcat -m 900 -a 0 hash5.txt /usr/share/wordlists/rockyou.txt
279412f945939ba78ce0758d3fd83daa:Eternity22
```

---

## Level 2

### 1. SHA-256 (`-m 1400`)
- **Hash:** `F09EDCB1FCEFC6DFB23DC3505A882655FF77375ED8AA2D1C13F640FCCC2D0C85` (64 hex chars → SHA-256)

```text
$ hashcat -m 1400 -a 0 l2_1.txt /usr/share/wordlists/rockyou.txt
f09edcb1fcefc6dfb23dc3505a882655ff77375ed8aa2d1c13f640fccc2d0c85:paule
```

### 2. NTLM (`-m 1000`)
- **Hash:** `1DFECA0C002AE40B8619ECF94819CC1B` (32 hex chars → Windows NTLM = `MD4(UTF-16LE(pass))`)

```text
$ hashcat -m 1000 -a 0 l2_2.txt /usr/share/wordlists/rockyou.txt
1dfeca0c002ae40b8619ecf94819cc1b:n63umy8lkf4i
```

### 3. sha512crypt (`-m 1800`)
- **Hash:** `$6$aReallyHardSalt$6WKUTqzq.UQQmrm0p/T7MPpMbGNnzXPMAXi4bJMl9be.cfi3/qxIf.hsGpS41BqMhSrHVXgMpdjS6xeKZAs02.`
- The `$6$` prefix identifies Linux `/etc/shadow` **sha512crypt** (with embedded salt `aReallyHardSalt`). Because it is slow, narrowing `rockyou.txt` to 6-character entries speeds it up:

```text
$ awk 'length($0) == 6' /usr/share/wordlists/rockyou.txt > rockyou_6.txt
$ hashcat -m 1800 -a 0 l2_3.txt rockyou_6.txt
$6$aReallyHardSalt$6WKUTqzq.UQQmrm0p/T7MPpMbGNnzXPMAXi4bJMl9be.cfi3/qxIf.hsGpS41BqMhSrHVXgMpdjS6xeKZAs02.:waka99
```

### 4. Salted SHA-1 / HMAC-SHA1 (`-m 160`)
- **Hash:** `e5d8870e5bdd26602cab8dbe07a942c8669e56d6` | **Salt:** `tryhackme`
- Format the input file as `hash:salt` and use Hashcat mode **`160`** (`HMAC-SHA1 (key = $salt)`):

```text
$ echo "e5d8870e5bdd26602cab8dbe07a942c8669e56d6:tryhackme" > l2_4.txt
$ hashcat -m 160 -a 0 l2_4.txt /usr/share/wordlists/rockyou.txt
e5d8870e5bdd26602cab8dbe07a942c8669e56d6:tryhackme:481616481616
```

---

## Alternative Solutions

- **John the Ripper** (supports all 9 formats cleanly via `--format=Raw-MD5`, `Raw-SHA1`, `Raw-SHA256`, `bcrypt`, `Raw-MD4`, `NT`, `sha512crypt`, and `HMAC-SHA1`):
  ```text
  $ john --format=NT --wordlist=/usr/share/wordlists/rockyou.txt l2_2.txt
  $ john --format=sha512crypt --wordlist=rockyou_6.txt l2_3.txt
  ```
- **Verify HMAC-SHA1 directly in Python**:
  ```python
  import hashlib, hmac

  digest = hmac.new(b"tryhackme", b"481616481616", hashlib.sha1).hexdigest()
  print(digest)
  # e5d8870e5bdd26602cab8dbe07a942c8669e56d6
  ```
- **Online lookup databases**: Unsalted hashes (`MD5`, `SHA-1`, `SHA-256`, `MD4`, `NTLM`) can also be checked instantaneously on [CrackStation](https://crackstation.net/) or [Hashes.com](https://hashes.com/en/decrypt/hash), whereas salted/slow hashes (`bcrypt`, `sha512crypt`, `HMAC-SHA1`) must be audited offline with Hashcat or John.

## Key Takeaways

- Recognizing length + modular crypt prefixes (`$1$` = md5crypt, `$2a$/$2y$` = bcrypt, `$5$` = sha256crypt, `$6$` = sha512crypt) lets you pick the exact Hashcat mode immediately.
- When facing slow KDFs (`bcrypt`, `sha512crypt`), pruning your wordlist by length or character class makes CPU auditing orders of magnitude faster.

## Summary of Answers

| Level | Algorithm | Hashcat Mode | Answer |
| :---: | :--- | :---: | :--- |
| L1 #1 | MD5 | `0` | `easy` |
| L1 #2 | SHA-1 | `100` | `password123` |
| L1 #3 | SHA-256 | `1400` | `letmein` |
| L1 #4 | bcrypt | `3200` | `bleh` |
| L1 #5 | MD4 | `900` | `Eternity22` |
| L2 #1 | SHA-256 | `1400` | `paule` |
| L2 #2 | NTLM | `1000` | `n63umy8lkf4i` |
| L2 #3 | sha512crypt | `1800` | `waka99` |
| L2 #4 | HMAC-SHA1 | `160` | `481616481616` |
