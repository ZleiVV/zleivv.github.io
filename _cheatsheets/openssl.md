---
title: OpenSSL & Encoding
domain: Cryptography
icon: fas fa-lock
description: CLI Base64/Hex/ROT decoding, checksums, RSA key inspection, and AES decryption.
order: 10
---

[← Back to Cheatsheets](/cheatsheets/)

## Base64 Encode & Decode

Quickly encode or decode Base64 strings from the terminal:

```text
$ echo 'RkxBR3tiYXNlNjRfaXNfZWFzeX0=' | base64 -d
FLAG{base64_is_easy}
```

## Hex to ASCII & ASCII to Hex (`xxd`)

Convert between hex strings and raw bytes:

```text
$ echo '464c41477b6865787d' | xxd -r -p
FLAG{hex}

$ echo -n 'FLAG{hex}' | xxd -p
464c41477b6865787d
```

## ROT13 / Caesar Shift (`tr`)

Decode ROT13 without leaving the shell:

```text
$ echo 'SYNT{ebg13}' | tr 'A-Za-z' 'N-ZA-Mn-za-m'
FLAG{rot13}
```

## UUdecode (`uudecode`)

Decode legacy Unix-to-Unix (`begin 644 ... end`) encoded blocks to stdout (`-o -`):

```text
$ uudecode -o - ch1.txt
Very simple ;)
PASS = ULTRASIMPLE
```

## Compute String & File Hashes (`md5sum`, `sha1sum`, `sha256sum`)

Always use `printf` (no trailing newline!) when hashing literal strings:

```text
$ printf "weak" | md5sum
7ecc19e1a0be36ba2c6f05d06b5d3058  -

$ printf "4dM1n" | sha1sum
a7c9d5a37201c08c5b7b156173bea5ec2063edf9  -

$ sha256sum challenge.bin
e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855  challenge.bin
```

## Verify Cisco Type 5 / Linux `$1$` md5crypt Hashes

Recompute an MD5-crypt hash with a known salt to verify a candidate password instantly:

```text
$ openssl passwd -1 -salt p8Y6 "6sK0_enable"
$1$p8Y6$MCdRLBzuGlfOs9S.hXOp0.
```

## Inspect an RSA Public Key

Display modulus (`n`) and public exponent (`e`) from a `.pem` key:

```text
$ openssl rsa -pubin -in pubkey.pem -text -noout
Public-Key: (1024 bit)
Modulus:
    00:c4:9a:1f:...
Exponent: 65537 (0x10001)
```

## Inspect an X.509 Certificate

Check subject, issuer, SANs, and validity dates of a `.crt` / `.pem` certificate:

```text
$ openssl x509 -in cert.pem -text -noout | head -n 10
Certificate:
    Data:
        Version: 3 (0x2)
        Subject: CN = ctf.local
```

## Decrypt AES-256-CBC with OpenSSL

Decrypt a file encrypted with `openssl enc`:

```text
$ openssl enc -d -aes-256-cbc -pbkdf2 -in secret.enc -out plain.txt -pass pass:mysecret
$ cat plain.txt
FLAG{openssl_aes_decrypted}
```
