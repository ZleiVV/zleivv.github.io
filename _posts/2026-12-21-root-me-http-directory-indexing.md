---
title: "[Root-Me] Web - HTTP - Directory indexing"
date: 2026-12-21 13:25:00 +0100
categories: [Web, Root-Me]
tags: [root-me, web, web-server, http, directory-indexing, misconfiguration, curl, ffuf]
image:
  path: /assets/post/root-me/icon.svg
  alt: Root-Me Logo
---

A write-up for the **HTTP - Directory indexing** challenge from [Root-Me](https://www.root-me.org/en/Challenges/Web-Server/HTTP-Directory-indexing) (Web - Server category).

## HTTP - Directory indexing

**Goal**  
The challenge (`http://challenge01.root-me.org/web-serveur/ch4/`) demonstrates an Apache/Nginx web server misconfiguration where **automatic directory listing (`Options +Indexes`)** is left enabled. Our goal is to locate the hidden directory structure and read the exposed backup file containing the administrator password.

**Tools used**
- Browser View Source (`Ctrl+U`)
- `curl` / `ffuf` *(alternatives)*

**Solution**

1. **Inspect the HTML source for hidden paths**

   Viewing the page source of `http://challenge01.root-me.org/web-serveur/ch4/` reveals a commented-out include pointing to an `admin/` directory:

   ```html
   <!-- include("admin/pass.html") -->
   ```

2. **Browse the `admin/` directory**

   Visiting `admin/pass.html` is a decoy, so strip the filename and browse the parent directory directly (`http://challenge01.root-me.org/web-serveur/ch4/admin/`). Because directory indexing is enabled and there is no `index.html` inside `admin/`, Apache lists all contents — revealing a `backup/` folder!

3. **Read the backup file**

   Navigate into `admin/backup/` and open `admin.txt`:

   ```text
   $ curl -s http://challenge01.root-me.org/web-serveur/ch4/admin/backup/admin.txt
   Password / Mot de passe : LINUX
   ```

## Alternative Solutions

- **Directory discovery with `ffuf` or `gobuster`** (useful when there is no HTML comment hinting at `/admin/`):
  ```text
  $ ffuf -u http://challenge01.root-me.org/web-serveur/ch4/FUZZ -w /usr/share/wordlists/dirb/common.txt -mc 200,301,302
  admin        [Status: 301, Size: 332]
  ```
- **Recursive inspection with `curl`**:
  ```text
  $ curl -s http://challenge01.root-me.org/web-serveur/ch4/admin/ | grep -o 'href="[^"]*"'
  href="backup/"
  href="pass.html"
  ```

## Security Notes

- Always disable automatic directory listings in production:
  - **Apache**: `Options -Indexes` in `.htaccess` or your `VirtualHost` configuration.
  - **Nginx**: `autoindex off;` (the default).
- Never store plaintext backup files (`.txt`, `.bak`, `.sql`, `.zip`) inside the web root.

## Flag

> `LINUX`
{: .prompt-tip }
