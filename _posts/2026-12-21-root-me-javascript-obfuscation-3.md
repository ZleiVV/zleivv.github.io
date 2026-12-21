---
title: "[Root-Me] Web - Javascript - Obfuscation 3"
date: 2026-12-21 12:40:00 +0100
categories: [Web, Root-Me]
tags: [root-me, web, web-client, javascript, obfuscation, hex, fromcharcode, devtools, python]
image:
  path: /assets/post/root-me/icon.svg
  alt: Root-Me Logo
---

A write-up for the **Javascript - Obfuscation 3** challenge from [Root-Me](https://www.root-me.org/en/Challenges/Web-Client/Javascript-Obfuscation-3) (Web - Client category).

## Javascript - Obfuscation 3

**Goal**  
This challenge introduces a clever **decoy / rabbit hole** inside obfuscated JavaScript: a function named `dechiffre(pass_enc)` looks like it decrypts the password, but reading carefully shows it always evaluates to `"FAUX PASSWORD HAHA"`. Meanwhile, the real password is stored in a hex-escaped string representing comma-separated ASCII character codes! Our goal is to cut through the misdirection and decode the real password.

**Tools used**
- Browser DevTools Console
- `python3` / `xxd` *(alternatives)*

**Solution**

1. **Inspect the JavaScript source**

   In the page source, you will find `dechiffre(pass_enc)` along with a hex-escaped string passed to it:

   ```javascript
   var pass_enc = "\x35\x35\x2c\x35\x36\x2c\x35\x34\x2c\x37\x39\x2c\x31\x31\x35\x2c\x36\x39\x2c\x31\x31\x34\x2c\x31\x31\x36\x2c\x31\x30\x37\x2c\x34\x39\x2c\x35\x30";
   ```

   Notice how inside `dechiffre(pass_enc)`, the function overwrites or ignores the real result and constructs a fake string (`"FAUX PASSWORD HAHA"`). However, the `pass_enc` argument itself is suspicious!

2. **Decode the hex-escaped string (`\xXX`)**

   Evaluate `pass_enc` in the browser console (JavaScript automatically interprets `\xXX` hex escapes):

   ```javascript
   var pass_enc = "\x35\x35\x2c\x35\x36\x2c\x35\x34\x2c\x37\x39\x2c\x31\x31\x35\x2c\x36\x39\x2c\x31\x31\x34\x2c\x31\x31\x36\x2c\x31\x30\x37\x2c\x34\x39\x2c\x35\x30";
   console.log(pass_enc);
   // "55,56,54,79,115,69,114,116,107,49,50"
   ```

   That produces a comma-separated list of **decimal ASCII codes** (`55`, `56`, `54`, `79`, `115`, `69`, `114`, `116`, `107`, `49`, `50`)!

3. **Convert the decimal ASCII codes to characters**

   Pass the numbers to `String.fromCharCode()`:

   ```javascript
   String.fromCharCode(...pass_enc.split(',').map(Number))
   // "786OsErtk12"
   ```

## Alternative Solutions

- **Pure-Python one-liner**:
  ```python
  raw = "\x35\x35\x2c\x35\x36\x2c\x35\x34\x2c\x37\x39\x2c\x31\x31\x35\x2c\x36\x39\x2c\x31\x31\x34\x2c\x31\x31\x36\x2c\x31\x30\x37\x2c\x34\x39\x2c\x35\x30"
  print("".join(chr(int(n)) for n in raw.split(",")))
  # 786OsErtk12
  ```
- **Linux CLI (`printf` + `awk`)**:
  ```text
  $ printf "\x35\x35\x2c\x35\x36\x2c\x35\x34\x2c\x37\x39\x2c\x31\x31\x35\x2c\x36\x39\x2c\x31\x31\x34\x2c\x31\x31\x36\x2c\x31\x30\x37\x2c\x34\x39\x2c\x35\x30" \
    | awk -F, '{for(i=1;i<=NF;i++) printf "%c",$i; print ""}'
  786OsErtk12
  ```
- **CyberChef**: Chain **Unescape string** (or **From Hex** with `\x` delimiter) → **From Charcode** (Base 10, Comma delimiter).

## Key Takeaways

- Always inspect the **inputs and constants** in obfuscated scripts, not just the return value of helper functions — CTF authors love putting fake branches or misleading function names as decoys.

## Flag

> `786OsErtk12`
{: .prompt-tip }
