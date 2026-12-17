---
title: Linux System Inspection
domain: System
icon: fas fa-terminal
description: Essential Linux commands for user context, permissions, services, and system auditing.
order: 14
---

[← Back to Cheatsheets](/cheatsheets/)

## User, Groups & Kernel Information

Check current identity, group memberships, and OS/kernel version:

```text
$ id && uname -a
uid=1001(ctf) gid=1001(ctf) groups=1001(ctf),27(sudo)
Linux challenge 6.1.0-18-amd64 #1 SMP x86_64 GNU/Linux
```

## List Allowed `sudo` Commands

Check whether the current user can run specific commands with elevated privileges:

```text
$ sudo -l
User ctf may run the following commands on challenge:
    (root) NOPASSWD: /usr/bin/find
```

## Find SUID Binaries

Locate executables with the SUID bit set (`-perm -4000`):

```text
$ find / -perm -4000 -type f 2>/dev/null
/usr/bin/passwd
/usr/bin/sudo
/usr/local/bin/custom_backup
```

## Inspect Linux File Capabilities

Check binaries granted special kernel capabilities (e.g., `cap_setuid`, `cap_dac_read_search`):

```text
$ getcap -r / 2>/dev/null
/usr/bin/python3.11 cap_setuid=ep
```

## List Listening Network Ports & Processes

Identify internal-only services bound to `127.0.0.1`:

```text
$ ss -tulpn
Netid State  Local Address:Port   Process
tcp   LISTEN 127.0.0.1:8080       users:(("python3",pid=812,fd=3))
tcp   LISTEN 0.0.0.0:22           users:(("sshd",pid=410,fd=3))
```

## Check Scheduled Cron Jobs

Review system-wide crontabs and periodic scripts:

```text
$ cat /etc/crontab && ls -la /etc/cron*
* * * * * root /opt/scripts/cleanup.sh
```

## Search Files by Name or Content

Quickly locate flags, configs, or writable files:

```text
$ find / -name "*flag*" 2>/dev/null
/home/admin/flag.txt

$ grep -rn "password" /etc/ /var/www/ 2>/dev/null | head -n 5
/var/www/html/config.php:12:$db_pass = "s3cr3t";
```
