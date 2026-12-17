---
title: Volatility 3
domain: Forensic & Stego
icon: fas fa-memory
description: Windows and Linux RAM memory dump analysis for digital forensic challenges.
order: 13
---

[← Back to Cheatsheets](/cheatsheets/)

## Identify OS & Kernel Information

First step on any Windows memory dump to confirm version and architecture:

```text
$ vol -f memory.raw windows.info
Variable        Value
Kernel Base     0xf80002652000
NTBuildLab      19041.1.amd64fre.vb_release
Is64Bit         True
```

## List Running Processes (`pstree` / `pslist`)

Spot suspicious child processes (e.g., `cmd.exe`, `powershell.exe`, `notepad.exe`):

```text
$ vol -f memory.raw windows.pstree
PID   PPID  ImageFileName
 420   312  explorer.exe
* 1844 420  powershell.exe
** 2104 1844 notepad.exe
```

## Inspect Process Command-Line Arguments

Check commands executed in shells or scripts launched with flags:

```text
$ vol -f memory.raw windows.cmdline
PID   Process         Args
1844  powershell.exe  powershell.exe -enc RkxBR3ttZW1vcnl9
2104  notepad.exe     notepad.exe C:\Users\ctf\Desktop\flag.txt
```

## List Network Connections (`netscan`)

Discover active sockets, listening ports, and remote IPs:

```text
$ vol -f memory.raw windows.netscan
Proto  LocalAddr       ForeignAddr     State        PID   Owner
TCPv4  10.0.2.15:49210 192.168.1.5:443 ESTABLISHED  1844  powershell.exe
```

## Scan for Files in Memory & Dump Them

Locate file objects in RAM and extract them by virtual offset (`--virtaddr` or `--physaddr`):

```text
$ vol -f memory.raw windows.filescan | grep -i flag
0x8a0142f0  \Users\ctf\Desktop\flag.txt

$ vol -f memory.raw -o ./dump windows.dumpfiles --physaddr 0x8a0142f0
```

## Inspect Environment Variables

Check if secrets or flags were stored in process environment variables:

```text
$ vol -f memory.raw windows.envars --pid 1844
PID   Process         Variable    Value
1844  powershell.exe  CTF_SECRET  FLAG{env_var_in_ram}
```
