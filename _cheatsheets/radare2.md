---
title: Radare2 (r2)
domain: Reverse & Pwn
icon: fas fa-microchip
description: Fast CLI static binary analysis for ELF and PE executables — functions, strings, xrefs, and disassembly.
order: 17
---

[← Back to Cheatsheets](/cheatsheets/)

## Open & Auto-Analyze a Binary

Load an ELF or Windows PE binary and run initial analysis (`-A`):

```text
$ r2 -A ./ch15.exe
[0x004014e0]>
```

## List All Functions (`afl`)

Inspect entry points, `main`, and helper functions:

```text
[0x004014e0]> afl
0x00401726    6 112          fcn.00401726
0x004017b8    5 96           main
```

## List Data-Section Strings (`iz` / `izz`)

View strings inside `.rodata` / `.rdata` (`iz`) or across the entire binary (`izz`):

```text
[0x004014e0]> iz
001 0x00002a44 0x00404044 14 15 .rdata ascii Usage: %s pass
002 0x00002a54 0x00404054 12 13 .rdata ascii Gratz man :)
003 0x00002a60 0x00404060 14 15 .rdata ascii Wrong password
```

## Find Cross-References to a String (`axt`)

Locate which function references a success or error message:

```text
[0x004014e0]> axt 0x00404054
main 0x401802 [DATA] mov dword [esp], str.Gratz_man_:_
```

## Seek & Disassemble a Function (`s` + `pdf`)

Jump to `main` (or any helper address) and print its disassembly:

```text
[0x004014e0]> s fcn.00401726
[0x00401726]> pdf
| 0x00401730  cmp dword [arg_ch], 7
| 0x00401737  cmp byte [eax], 0x53     ; 'S'
| 0x0040173d  cmp byte [eax + 1], 0x50 ; 'P'
...
```

## Non-Interactive One-Liner (`-q -c`)

Run analysis commands and exit cleanly without entering the interactive prompt:

```text
$ r2 -q -c "aaa; iz; pdf @ main" ./ch15.exe
```

## Visual & Graph Mode (`VV`)

Switch to interactive control-flow graph view inside the terminal:

```text
[0x004017b8]> VV
# Press 'p' to cycle views, 'q' to exit visual mode
```
