---
title: file / strings / checksec
domain: Reverse & Pwn
icon: fas fa-microchip
description: First-pass static inspection of ELF/PE binaries, embedded strings, and protections.
order: 6
---

[← Back to Cheatsheets](/cheatsheets/)

## Identify Binary Format & Architecture

Check whether a binary is 32-bit or 64-bit, dynamically or statically linked, and stripped or not:

```text
$ file ch1.bin
ch1.bin: ELF 32-bit LSB executable, Intel i386, version 1 (SYSV), dynamically linked, not stripped
```

## Extract Printable ASCII Strings

Dump readable strings (minimum length 6 to reduce noise):

```text
$ strings -n 6 ch1.bin
/lib/ld-linux.so.2
strcmp
123456789
Veuillez entrer le mot de passe :
```

## Extract UTF-16LE Strings (Windows PE / .NET)

Useful when reversing Windows executables that store wide strings:

```text
$ strings -el app.exe
Enter license key:
Valid_Key_2026
```

## Search Strings with File Offsets

Show the hex offset (`-t x`) of each string to cross-reference in a disassembler:

```text
$ strings -t x ch1.bin | grep -i pass
    860 Veuillez entrer le mot de passe :
    884 Bien joue, vous pouvez valider l'epreuve avec le pass : %s!
```

## Check Binary Security Mitigations

Inspect RELRO, Stack Canary, NX, and PIE before attempting binary analysis or exploitation:

```text
$ checksec --file=challenge
RELRO           STACK CANARY      NX            PIE
Partial RELRO   No canary found   NX enabled    No PIE
```

## List Required Shared Libraries

See which libc or custom `.so` libraries the binary links against:

```text
$ ldd ch1.bin
    linux-gate.so.1 (0xf7f39000)
    libc.so.6 => /lib/i386-linux-gnu/libc.so.6 (0xf7d00000)
```
