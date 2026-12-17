---
title: Hashcat & John the Ripper
domain: Cryptography
icon: fas fa-key
description: Hash identification, dictionary auditing, archive hash extraction, and common modes.
order: 9
---

[← Back to Cheatsheets](/cheatsheets/)

## Identify a Hash Format

Determine likely hash algorithms before choosing a mode:

```text
$ hashid '5d41402abc4b2a76b9719d911017c592'
[+] MD2
[+] MD5
[+] MD4
```

## Hashcat — Dictionary Mode (`-a 0`)

Common hash modes: `0` (MD5), `100` (SHA-1), `1400` (SHA-256), `1800` (sha512crypt), `3200` (bcrypt):

```text
$ hashcat -m 0 -a 0 hashes.txt /usr/share/wordlists/rockyou.txt
5d41402abc4b2a76b9719d911017c592:hello
Status...........: Cracked
```

## Hashcat — Show Cracked Passwords

Display results already saved in Hashcat's potfile:

```text
$ hashcat -m 0 hashes.txt --show
5d41402abc4b2a76b9719d911017c592:hello
```

## Hashcat — Mask Attack (`-a 3`)

Test structured patterns (e.g., 4 lowercase letters + 2 digits `?l?l?l?l?d?d`):

```text
$ hashcat -m 1400 -a 3 hashes.txt '?l?l?l?l?d?d'
Status...........: Cracked
```

## John the Ripper — Wordlist Mode

Run a wordlist against an extracted hash file:

```text
$ john --wordlist=/usr/share/wordlists/rockyou.txt hashes.txt
Loaded 1 password hash (Raw-MD5 [MD5 256/256 AVX2])
hello            (?)
1g 0:00:00:00 DONE
```

## John — Show Cracked Results

Print previously recovered entries from `~/.john/john.pot`:

```text
$ john --show hashes.txt
?:hello
1 password hash cracked, 0 left
```

## Extract Hashes from Protected Archives & SSH Keys

Convert ZIP, RAR, PDF, or SSH private keys into John-compatible hash files:

```text
$ zip2john secret.zip > zip.hash
$ ssh2john id_rsa > ssh.hash
$ john --wordlist=/usr/share/wordlists/rockyou.txt zip.hash
```
