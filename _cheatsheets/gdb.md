---
title: GDB / pwndbg
domain: Reverse & Pwn
icon: fas fa-bug
description: Interactive debugging, breakpoints, disassembly, register inspection, and memory dumps.
order: 8
---

[← Back to Cheatsheets](/cheatsheets/)

## Launch GDB in Intel Syntax

Start GDB quietly with readable Intel assembly:

```text
$ gdb -q -ex "set disassembly-flavor intel" ./ch1.bin
Reading symbols from ./ch1.bin...
(gdb)
```

## List Functions & Disassemble `main`

Identify interesting functions and inspect `main`:

```text
(gdb) info functions
0x080484b0  check_password
0x08048504  main

(gdb) disas main
0x08048504 <+0>:  push   ebp
0x08048505 <+1>:  mov    ebp,esp
...
```

## Set Breakpoints & Run

Break at `main` or a specific address, then run the binary (optionally passing arguments):

```text
(gdb) b main
Breakpoint 1 at 0x8048504
(gdb) b *0x08048562
Breakpoint 2 at 0x8048562
(gdb) run
Breakpoint 1, 0x08048504 in main ()
```

## Step Through Instructions

Control execution instruction by instruction:

```text
(gdb) ni        # next instruction (step over function calls)
(gdb) si        # step instruction (step into function calls)
(gdb) c         # continue until next breakpoint
(gdb) finish    # run until current function returns
```

## Inspect Registers & Stack

Check CPU registers and dump words on the stack:

```text
(gdb) info registers eax ebx ecx edx esp ebp eip
eax            0x0       0
esp            0xffffd120 0xffffd120
eip            0x8048562  0x8048562 <main+94>

(gdb) x/16wx $esp
0xffffd120: 0x0804a008  0x080486c0  0x00000000  0xf7ffd000
```

## Examine Memory as Strings or Instructions

Read null-terminated strings (`x/s`) or instructions (`x/10i`) at an address:

```text
(gdb) x/s 0x080486c0
0x80486c0: "123456789"

(gdb) x/5i $eip
=> 0x8048562 <main+94>:  call   0x80483d0 <strcmp@plt>
   0x8048567 <main+99>:  test   eax,eax
```

## Modify Register / Return Value at Runtime

Bypass a simple check (e.g. `ptrace` or `strcmp` return value in `eax`) during analysis:

```text
(gdb) set $eax = 0
(gdb) c
Bien joue, vous pouvez valider l'epreuve !
```
