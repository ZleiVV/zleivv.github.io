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

Common hash modes: `0` (MD5), `100` (SHA-1), `500` (md5crypt / Cisco Type 5), `1000` (NTLM / NT), `1400` (SHA-256), `1800` (sha512crypt), `3000` (LM), `3200` (bcrypt):

```text
$ hashcat -m 0 -a 0 hashes.txt /usr/share/wordlists/rockyou.txt
5d41402abc4b2a76b9719d911017c592:hello
Status...........: Cracked
```

## Hashcat — Windows LM (`-m 3000`) & NT (`-m 1000`)

In `LM:NT` dumps, `aad3b435b51404ee` is the empty 7-char LM half (meaning password length <= 7 if it appears in the second half):

```text
$ hashcat -m 3000 -a 0 lm.hash /usr/share/wordlists/rockyou.txt
d3bf255c530633b9aad3b435b51404ee:ADMIN!!

$ hashcat -m 1000 -a 0 nt.hash /usr/share/wordlists/rockyou.txt
b4f79698831d92b61f886438e36c0c52:iloveyou99!
```

## Hashcat — Cisco IOS Type 5 / md5crypt (`-m 500`)

Audit `$1$<salt>$<hash>` digests from Cisco configs or Linux `/etc/shadow`:

```text
$ hashcat -m 500 -a 0 cisco.hash wordlist.txt
$1$p8Y6$MCdRLBzuGlfOs9S.hXOp0.:6sK0_enable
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
