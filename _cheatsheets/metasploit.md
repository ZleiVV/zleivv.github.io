---
title: Metasploit (msfconsole)
domain: Reverse & Pwn
icon: fas fa-shield-alt
description: Basic msfconsole navigation, module search, workspace management, and TODO slots for lab notes.
order: 19
---

[← Back to Cheatsheets](/cheatsheets/)

## Launch `msfconsole` (Quiet Mode)

Start the console without the ASCII banner:

```text
$ msfconsole -q
msf6 >
```

## Search & Inspect Modules

Search the module database by CVE, service name, or platform, then inspect metadata before use:

```text
msf6 > search cve:2017-0144
msf6 > info <module_path>
```

## Configure Options & Workspaces

Organize targets cleanly inside a workspace and review module options:

```text
msf6 > workspace -a ctf_lab
msf6 > use <module_path>
msf6 > show options
```

## Check Vulnerability Status (Non-Destructive)

Many auxiliary/scanner modules include a safe `check` command or discovery mode:

```text
msf6 > check
```

## Session Management Basics

List, inspect, or return to backgrounded lab sessions:

```text
msf6 > sessions -l
msf6 > sessions -i <ID>
```

## Personal Lab Notes

> **TODO:** Add your own authorized lab commands (e.g., TryHackMe *Blue* / *Ice* notes) here.
{: .prompt-info }

```text
# TODO: Insert your own lab notes & outputs here
```

## Defensive Detection Tips

- Monitor for suspicious child processes spawned by network services (e.g. `spoolsv.exe`, `cmd.exe`, `powershell.exe`, `icecast2.exe`).
- Keep OS and third-party services patched, restrict administrative ports (`445`, `3389`), and enable EDR/Defender logging.
