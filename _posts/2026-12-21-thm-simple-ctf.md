---
title: "[TryHackMe] Realistic - Simple CTF"
date: 2026-12-21 15:25:00 +0100
categories: [Realistic, TryHackMe]
tags: [tryhackme, realistic, linux, nmap, ffuf, ftp, ssh, sqli, sudo, remediation]
image:
  path: /assets/post/thm/icon.png
  alt: TryHackMe Logo
---

A write-up for the **Simple CTF** lab room from [TryHackMe](https://tryhackme.com/room/easyctf) (Realistic category).

## Simple CTF

**Goal**  
**Simple CTF** is a beginner-friendly Linux machine on TryHackMe covering the full assessment lifecycle: port scanning, anonymous FTP review, web directory discovery, identifying a known CMS vulnerability (**CVE-2019-9053**), authenticating over a non-standard SSH port (`2222`), reviewing overly permissive `sudo` rules, and recovering both `user.txt` and `root.txt`.

**Tools used**
- `nmap` — service and port enumeration
- `ffuf` / `gobuster` — web directory discovery
- `ftp` / `ssh` — standard network clients
- `sudo -l` — auditing local privilege configuration

---

## Walkthrough & Methodology

### 1. Port Scanning & Service Discovery

Start with a full port scan to make sure non-standard high ports are not missed:

```text
$ nmap -sC -sV -p- <TARGET_IP>
PORT     STATE SERVICE VERSION
21/tcp   open  ftp     vsftpd 3.0.3 (Anonymous FTP login allowed)
80/tcp   open  http    Apache httpd 2.4.18 ((Ubuntu))
2222/tcp open  ssh     OpenSSH 7.2p2 Ubuntu
```

Key reconnaissance answers:
- **Services running under port 1000:** `2` (`21` FTP and `80` HTTP)
- **Service running on the higher port (`2222`):** `ssh`

### 2. Anonymous FTP & Web Directory Discovery

1. **Checking FTP (`port 21`)**: Anonymous login (`anonymous` / empty password) succeeds and reveals `/pub/ForMitch.txt`. Reading this note warns a user named **`mitch`** that his password is weak and needs to be changed.
2. **Enumerating HTTP (`port 80`)**: Scanning common directories uncovers `/simple/`:

   ```text
   $ ffuf -u http://<TARGET_IP>/FUZZ -w /usr/share/wordlists/dirb/common.txt -mc 200,301,302
   robots.txt   [Status: 200]
   simple       [Status: 301]
   ```

   Visiting `http://<TARGET_IP>/simple/` shows **CMS Made Simple version 2.2.8** displayed right in the page footer.

### 3. Identifying the CMS Vulnerability (`CVE-2019-9053`)

Researching CMS Made Simple `2.2.8` identifies **CVE-2019-9053**, a time-based **SQL injection** (`sqli`) flaw in the `News` module (`m1_idlist` parameter). Validating this issue in the lab exposes the CMS user record (`mitch`, salted MD5 digest) and leads to the weak password **`secret`**.

### 4. SSH Access & User Flag

Reusing Mitch's credentials on the SSH service listening on port `2222`:

```text
$ ssh mitch@<TARGET_IP> -p 2222
mitch@Machine:~$ ls -la
user.txt
mitch@Machine:~$ cat user.txt
G00d j0b, keep up!
```

Listing `/home` also answers the room's enumeration question about another local user on the machine:

```text
mitch@Machine:~$ ls /home
mitch  sunbath
```

### 5. Auditing `sudo` Permissions & Root Flag

Checking what elevated commands `mitch` is allowed to run immediately reveals an overly permissive rule:

```text
mitch@Machine:~$ sudo -l
User mitch may run the following commands on Machine:
    (root) NOPASSWD: /usr/bin/vim
```

Because `vim` is an interactive editor capable of spawning subshells (a classic configuration risk documented on [GTFOBins](https://gtfobins.github.io/)), granting passwordless `root` access to `/usr/bin/vim` allows reading `/root/root.txt` (`W3ll d0n3. You made it!`).

---

## Alternative Analysis Approaches

- **Checking `robots.txt` first**: Before running a full wordlist scan, `curl -s http://<TARGET_IP>/robots.txt` reveals useful hints about paths on the web server.
- **Evaluating SSH password strength**: Because the FTP note explicitly tipped off both the username (`mitch`) and weak password reuse, auditing the SSH service against common weak passwords also highlights why password reuse between web CMS accounts and SSH is dangerous.

## Defensive Remediation

- **Disable anonymous FTP** or ensure sensitive operational notes are never stored in world-readable shares.
- **Keep CMS platforms patched**: Upgrade CMS Made Simple beyond `2.2.9` to fix CVE-2019-9053 and hide software version banners in public footers.
- **Eliminate password reuse & enforce SSH keys**: Disable password authentication on SSH (`PasswordAuthentication no`) and require strong unique passwords everywhere.
- **Restrict `sudo` rules strictly**: Never grant `NOPASSWD` `sudo` rights to editors (`vim`, `nano`, `less`, `man`) or interpreters. If a user needs to edit one specific config file as root, use `sudoedit` (`visudo`) on that exact path.

## Flags

> - **Vulnerability:** `CVE-2019-9053` (`sqli`)
> - **Credentials:** `mitch` / `secret` (SSH port `2222`)
> - **Other user in `/home`:** `sunbath`
> - **User Flag (`user.txt`):** `G00d j0b, keep up!`
> - **Root Flag (`root.txt`):** `W3ll d0n3. You made it!`
{: .prompt-tip }
