---
title: objdump / readelf / ltrace / strace
domain: Reverse & Pwn
icon: fas fa-cogs
description: Disassembly in Intel syntax, ELF header inspection, and library/syscall tracing.
order: 7
---

[← Back to Cheatsheets](/cheatsheets/)

## Disassemble in Intel Syntax (objdump)

Disassemble executable sections and locate `main` or `strcmp` calls:

```text
$ objdump -d -M intel ch1.bin | grep -A 15 "<main>:"
08048504 <main>:
 8048504: 55                 push   ebp
 8048505: 89 e5              mov    ebp,esp
 ...
 8048562: e8 69 fe ff ff     call   80483d0 <strcmp@plt>
```

## Inspect ELF Sections (readelf)

List sections like `.text`, `.rodata`, `.data`, and `.bss` with addresses and sizes:

```text
$ readelf -S ch1.bin
  [Nr] Name      Type     Addr     Off    Size
  [13] .text     PROGBITS 08048400 000400 000240
  [15] .rodata   PROGBITS 08048680 000680 000120
```

## List Symbols (readelf)

Find function and global variable names in a non-stripped binary:

```text
$ readelf -s ch1.bin | grep FUNC
    42: 080484b0    64 FUNC    GLOBAL DEFAULT   13 check_password
    51: 08048504   142 FUNC    GLOBAL DEFAULT   13 main
```

## Trace Dynamic Library Calls (ltrace)

Observe calls to libc functions such as `strcmp`, `strncmp`, `strlen`, or `getenv`:

```text
$ ltrace ./ch1.bin
puts("Veuillez entrer le mot de passe :") = 34
strcmp("test123", "123456789")            = 67
puts("Dommage, essaye encore une fois.")  = 33
```

## Trace System Calls (strace)

Watch files opened, environment checks, or anti-debug calls like `ptrace`:

```text
$ strace ./challenge
openat(AT_FDCWD, "/etc/secret.key", O_RDONLY) = -1 ENOENT (No such file or directory)
ptrace(PTRACE_TRACEME)                        = -1 EPERM (Operation not permitted)
```

## Inspect Imported & Exported Symbols (nm)

Quickly list defined (`T`) and external (`U`) functions:

```text
$ nm -C ch1.bin | grep -E " [TU] "
         U printf@@GLIBC_2.0
         U strcmp@@GLIBC_2.0
08048504 T main
```
