---
title: "[TryHackMe] Realistic - RootMe"
date: 2026-12-22 12:00:00 +0100
categories: [Realistic, TryHackMe]
tags: [tryhackme, realistic, linux, nmap, gobuster, file-upload, suid, remediation]
image:
  path: /assets/post/thm/icon.png
  alt: TryHackMe Logo
---

A write-up for the **RootMe** beginner Linux lab room from [TryHackMe](https://tryhackme.com/room/rrootme) (Realistic category).

## RootMe

**Goal**  
**RootMe** is a classic beginner Linux CTF machine on TryHackMe designed to practice:
1. Port scanning and service version enumeration (`nmap`)
2. Hidden web directory discovery (`gobuster` / `ffuf`)
3. Identifying an unrestricted file upload misconfiguration
4. Auditing Linux SUID permissions (`find`)
5. Recovering both `user.txt` and `root.txt`

**Tools used**
- `nmap` — port discovery and service version detection
- `gobuster` / `ffuf` — web directory enumeration
- `find` — auditing SUID binaries on the Linux system
- Web browser — inspecting the discovered upload form

---

## Walkthrough & Methodology

### 1. Reconnaissance (`nmap`)

Start by scanning the lab machine to identify open TCP ports and service versions:

```text
$ nmap -sC -sV <TARGET_IP>
PORT   STATE SERVICE VERSION
22/tcp open  ssh     OpenSSH 7.6p1 Ubuntu
80/tcp open  http    Apache httpd 2.4.29 ((Ubuntu))
```

Key reconnaissance findings:
- **Open ports:** `2` (`22` SSH and `80` HTTP)
- **Apache version:** `2.4.29`
- **Service on port 22:** `ssh`

### 2. Web Directory Discovery

Enumerate hidden paths on the web server using `gobuster` (or `ffuf`):

```text
$ gobuster dir -u http://<TARGET_IP>/ -w /usr/share/wordlists/dirbuster/directory-list-2.3-medium.txt
/uploads              (Status: 301)
/css                  (Status: 301)
/js                   (Status: 301)
/panel                (Status: 301)
```

The hidden directory hosting the upload form is **`/panel/`**, and uploaded files are stored under **`/uploads/`**.

### 3. File Upload Assessment & `user.txt`

Inspecting `/panel/` reveals a file upload form that performs incomplete extension filtering (blocking standard `.php` files, while alternate PHP extensions such as `.php5` may still be accepted and executed by the server configuration).

> **TODO:** Add your own lab notes, screenshots, and commands here for verifying the upload behavior and locating `user.txt` (`/var/www/user.txt`).
{: .prompt-info }

```text
# TODO: Insert your own lab commands & output here
```

### 4. SUID Audit & `root.txt`

After obtaining local access in the lab, audit the filesystem for binaries with the **SUID** bit set (`root`-owned executables that run with elevated privileges):

```text
$ find / -user root -perm /4000 -type f 2>/dev/null
...
/usr/bin/python
...
```

The unusual SUID binary is **`/usr/bin/python`**. Allowing a general-purpose scripting interpreter to run with SUID `root` violates least privilege and allows elevated execution (see [GTFOBins](https://gtfobins.github.io/) for the security impact).

> **TODO:** Add your own lab notes, screenshots, and commands here for reviewing `/root/root.txt`.
{: .prompt-info }

```text
# TODO: Insert your own lab commands & output here
```

---

## Defensive Remediation

- **Secure file uploads**:
  - Use a strict **allowlist** of safe extensions and validate MIME types / file contents server-side.
  - Disable script execution inside upload directories (`/uploads/`) in Apache/Nginx configuration.
  - Store uploaded files outside the web root with randomized filenames and restrictive permissions.
- **Avoid dangerous SUID permissions**:
  - Never set the SUID bit on interpreters (`python`, `perl`, `ruby`, `bash`) or system utilities (`vim`, `find`).
  - Regularly audit SUID binaries on Linux hosts using `find / -perm -4000 -type f 2>/dev/null`.

## Flags

> - **Hidden Directory:** `/panel/`
> - **Weird SUID File:** `/usr/bin/python`
> - **User Flag (`user.txt`):** `THM{y0u_g0t_a_sh3ll}`
> - **Root Flag (`root.txt`):** `THM{pr1v1l3g3_3sc4l4t10n}`
{: .prompt-tip }
