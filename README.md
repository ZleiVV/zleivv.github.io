# ZleiVv — CTF Write-ups

[![Live Site](https://img.shields.io/badge/site-zleivv.github.io-blue?logo=githubpages)](https://zleivv.github.io)
[![Write-ups](https://img.shields.io/badge/write--ups-44-success)](_posts/)
[![Cheatsheets](https://img.shields.io/badge/cheatsheets-21-orange)](_cheatsheets/)
[![Theme](https://img.shields.io/badge/theme-Chirpy-informational?logo=jekyll)](https://github.com/cotes2020/jekyll-theme-chirpy)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

A personal repository and static website hosting **CTF (Capture The Flag) write-ups** and **tool cheatsheets** written in **English**.

Built with [Jekyll](https://jekyllrb.com/) and the [Chirpy](https://github.com/cotes2020/jekyll-theme-chirpy) theme, this site serves as a structured knowledge base documenting solved challenges, methodologies, alternative solving approaches, CLI references, and defensive lessons learned across cybersecurity domains.

**Live site:** <https://zleivv.github.io>

---

## Purpose

The goal of this project is to keep a clean, searchable, and chronological archive of cybersecurity challenges I have completed (such as [Root-Me](https://www.root-me.org/ZleiVv?lang=fr#97babde2f40e57f2d94e8252d3e17448), [Hack The Box](https://profile.hackthebox.com/profile/019d29dd-a781-73d1-90e1-b0f92adfc420), [TryHackMe](https://tryhackme.com/), and other CTF platforms), paired with dedicated per-tool cheatsheets. Each write-up focuses on explaining:

- The context and objective of the challenge
- The tools used for analysis and solving
- Step-by-step reconnaissance, methodology, commands, and screenshots
- **Alternative solutions** (CLI, Python, DevTools, online/offline tools)
- **Key takeaways / security notes** (remediation & defensive lessons)
- The final flag

---

## Published Write-ups (44)

Currently **37 Root-Me** and **7 TryHackMe** write-ups across 7 active categories:

### Realistic (4)
- [TryHackMe — Blue](_posts/2026-12-21-thm-blue.md)
- [TryHackMe — Ice](_posts/2026-12-21-thm-ice.md)
- [TryHackMe — RootMe](_posts/2026-12-22-thm-rootme.md)
- [TryHackMe — Simple CTF](_posts/2026-12-21-thm-simple-ctf.md)

### Reverse (3)
- [Root-Me — ELF x86 - 0 protection](_posts/2026-12-15-root-me-elf-x86-0-protection.md)
- [Root-Me — ELF x86 - Basic](_posts/2026-12-17-root-me-elf-x86-basic.md)
- [Root-Me — PE x86 - 0 protection](_posts/2026-12-21-root-me-pe-x86-0-protection.md)

### Cryptography (8)
- [Root-Me — Encoding - ASCII](_posts/2026-12-21-root-me-encoding-ascii.md)
- [Root-Me — Encoding - UU](_posts/2026-12-21-root-me-encoding-uu.md)
- [Root-Me — Hash - LM](_posts/2026-12-21-root-me-hash-lm.md)
- [Root-Me — Hash - Message Digest 5](_posts/2026-12-21-root-me-hash-md5.md)
- [Root-Me — Hash - NT](_posts/2026-12-21-root-me-hash-nt.md)
- [Root-Me — Hash - SHA-2](_posts/2026-12-21-root-me-hash-sha2.md)
- [Root-Me — Shift cipher](_posts/2026-12-21-root-me-shift-cipher.md)
- [TryHackMe — Crack the hash](_posts/2026-12-21-thm-crack-the-hash.md)

### Network (7)
- [Root-Me — FTP - authentication](_posts/2026-12-21-root-me-ftp-authentication.md)
- [Root-Me — TELNET - authentication](_posts/2026-12-21-root-me-telnet-authentication.md)
- [Root-Me — ETHERNET - frame](_posts/2026-12-21-root-me-ethernet-frame.md)
- [Root-Me — Twitter authentication](_posts/2026-12-21-root-me-twitter-authentication.md)
- [Root-Me — Bluetooth - Unknown file](_posts/2026-12-21-root-me-bluetooth-unknown-file.md)
- [Root-Me — CISCO - password](_posts/2026-12-21-root-me-cisco-password.md)
- [Root-Me — IP - Time To Live](_posts/2026-12-21-root-me-ip-ttl.md)

### OSINT (1)
- [TryHackMe — Geolocating Images](_posts/2026-12-21-thm-geolocating-images.md)

### Steganography (3)
- [Root-Me — EXIF - Metadata](_posts/2026-12-21-root-me-exif-metadata.md)
- [Root-Me — Dot and next line](_posts/2026-12-21-root-me-dot-and-next-line.md)
- [Root-Me — Steganomobile](_posts/2026-12-21-root-me-steganomobile.md)

### Web (18)
- *Root-Me — Web - Client (9)*:
  - [HTML - disabled buttons](_posts/2026-12-21-root-me-html-disabled-buttons.md)
  - [Javascript - Authentication](_posts/2026-12-21-root-me-javascript-authentication.md)
  - [Javascript - Source](_posts/2026-12-21-root-me-javascript-source.md)
  - [Javascript - Authentication 2](_posts/2026-12-21-root-me-javascript-authentication-2.md)
  - [Javascript - Obfuscation 1](_posts/2026-12-21-root-me-javascript-obfuscation-1.md)
  - [Javascript - Obfuscation 2](_posts/2026-12-21-root-me-javascript-obfuscation-2.md)
  - [Javascript - Native code](_posts/2026-12-21-root-me-javascript-native-code.md)
  - [Javascript - Webpack](_posts/2026-12-21-root-me-javascript-webpack.md)
  - [Javascript - Obfuscation 3](_posts/2026-12-21-root-me-javascript-obfuscation-3.md)
- *Root-Me — Web - Server (8)*:
  - [HTML - Source code](_posts/2026-12-21-root-me-html-source-code.md)
  - [HTTP - IP restriction bypass](_posts/2026-12-21-root-me-http-ip-restriction-bypass.md)
  - [HTTP - Open redirect](_posts/2026-12-21-root-me-http-open-redirect.md)
  - [HTTP - User-agent](_posts/2026-12-21-root-me-http-user-agent.md)
  - [Weak password](_posts/2026-12-21-root-me-weak-password.md)
  - [HTTP - Directory indexing](_posts/2026-12-21-root-me-http-directory-indexing.md)
  - [HTTP - POST](_posts/2026-12-21-root-me-http-post.md)
  - [SQL injection - Authentication](_posts/2026-12-21-root-me-sql-injection-authentication.md)
- *TryHackMe (1)*:
  - [Light](_posts/2026-12-21-thm-light.md)

---

## Site Navigation

The site is organized into six main sections in the left sidebar, along with global **Search** in the top bar, a **Theme Switcher** (`Light` / `Dark` / `System`), and quick links to **GitHub**, **X**, **Hack The Box**, and **Root-Me** at the bottom left.

### Home
The landing page displays the **latest activity** — newly published write-ups in reverse chronological order so recent additions are immediately accessible.

### Categories
Write-ups are grouped into **13 predefined CTF categories**:

| Category | Description |
| :--- | :--- |
| **Cryptography** | Classical and modern cryptography, ciphers, hashing, and attacks |
| **Forensic** | Disk images, memory dumps, logs, and digital artifact analysis |
| **Hardware** | Embedded systems, firmware, JTAG/UART, and signal analysis |
| **Misc** | Miscellaneous, logic, scripting, and unconventional CTF challenges |
| **Network** | Packet captures (`.pcap`), protocols, traffic analysis, and sniffing |
| **OSINT** | Open-source intelligence, geolocation, and public data investigation |
| **Programming** | Algorithmic and automation challenges requiring code |
| **Pwn** | Binary exploitation, memory corruption, and low-level exploitation |
| **Realistic** | Full end-to-end Boot2Root machines and multi-step lab scenarios (TryHackMe, HTB) |
| **Reverse** | Reverse engineering, cracking, binary analysis, and patching |
| **Steganography** | Hidden data in images, audio, documents, and other media |
| **System** | Linux/Windows administration, privileges, and system security |
| **Web** | Client-side and server-side web vulnerabilities (XSS, SQLi, SSRF, etc.) |

> All 13 categories are always displayed on the **Categories** page — even when they currently contain `0 posts`. Once a write-up is published in a category, it automatically turns into a clickable link with an updated post count and scoped platform sub-categories (such as `Root-Me`, `TryHackMe`, `Hack The Box`).

### Tags
While categories define the broad domain of a challenge, **Tags** provide fine-grained technical labels (for example: `root-me`, `linux`, `network`, `wireshark`, `pcap`, `elf`, `pe`, `x86`, `strings`, `javascript`, `sqli`, `http`, `hashcat`, etc.). They are displayed at the bottom of each write-up and make it easy to filter related posts across categories.

### Archives
A chronological **timeline** listing every write-up organized by year and publication date.

### Cheatsheets
An index page (`/cheatsheets/`) with quick search and domain filters (`Network`, `Web`, `Reverse & Pwn`, `Cryptography`, `Forensic & Stego`, `System`, `Scripting`) linking to **one dedicated Markdown page per tool** (`/cheatsheets/<tool>/`).

Each tool page provides expanded CLI commands inside plain ```` ```text ```` blocks paired with a concise **preview of the expected output**:
- **Network**: `Nmap`, `Wireshark / tshark`, `Netcat / Socat`, `Hydra`
- **Web**: `ffuf / Gobuster`, `curl`, `Browser DevTools & JS Deobfuscation`, `SQL Injection — Basics & Auth`, `sqlmap`
- **Reverse & Pwn**: `file / strings / checksec`, `objdump / readelf / ltrace / strace`, `GDB / pwndbg`, `Radare2 (r2)`, `Metasploit (msfconsole)`
- **Cryptography**: `Hashcat & John the Ripper`, `OpenSSL & Encoding`
- **Forensic & Stego**: `Binwalk / Foremost`, `ExifTool / Steghide / zsteg`, `Volatility 3`
- **System**: `Linux System Inspection`
- **Scripting**: `Python CTF One-Liners`

### About
Currently left empty / work in progress.

---

## Features

- **Dark / Light / System mode**: full theme switcher in the bottom-left sidebar dropdown (Chirpy v7.6+)
- **Custom CTF sidebar branding**: official Hack The Box cube SVG and official Root-Me skull SVG links
- **Scoped subcategory archives**: custom Jekyll generator creating `/categories/<category>/<platform>/` pages with exact per-category counts and hierarchical breadcrumbs
- **Theme-aware UI**: custom contrast styling so categories and cheatsheets remain clearly readable in both light and dark modes
- **Full-text search**: built-in client-side search bar across write-ups
- **Responsive layout**: designed for both desktop and mobile reading

---

## Repository Structure

```text
.
├── _cheatsheets/                    # Dedicated Markdown cheatsheet pages (21 tools)
├── _config.yml                      # Site metadata, collections (tabs, cheatsheets), and theme settings
├── _data/
│   ├── categories.yml               # Predefined list of the 13 English CTF categories and icons
│   ├── contact.yml                  # Sidebar social/contact icon links (GitHub, X, HTB, Root-Me)
│   ├── locales/en.yml               # English UI & browser tab labels (including Cheatsheets)
│   └── share.yml                    # Share buttons configuration for posts
├── _includes/
│   ├── icons/                       # Custom inline SVG logos (hackthebox.svg, rootme.svg)
│   ├── sidebar.html                 # Customized Chirpy sidebar rendering custom SVG icons
│   └── topbar.html                  # Customized Chirpy topbar with scoped subcategory breadcrumbs
├── _layouts/
│   ├── categories.html              # Custom Chirpy layout displaying empty predefined categories & scoped counts
│   └── cheatsheets.html             # Cheatsheets card-grid index layout with search and domain filters
├── _plugins/
│   ├── posts-lastmod-hook.rb        # Chirpy Git last-modified hook
│   └── subcategory-pages.rb         # Generates filtered /categories/<parent>/<platform>/ pages
├── _posts/                          # Published CTF write-ups (YYYY-MM-DD-platform-challenge.md)
├── _tabs/                           # Sidebar navigation pages (categories, tags, archives, cheatsheets, about)
├── _templates/
│   └── writeup.md                   # Reusable write-up template
├── assets/
│   ├── css/jekyll-theme-chirpy.scss # Custom SCSS overrides (sidebar logos, cheatsheets index styling)
│   └── post/                        # Platform logos and per-writeup screenshots
├── .github/workflows/
│   └── pages-deploy.yml             # CI/CD workflow (Jekyll build, htmlproofer check, GitHub Pages deploy)
├── Gemfile                          # Ruby dependencies (jekyll-theme-chirpy ~> 7.4)
└── index.html                       # Home page entry point
```

---

## Adding a New Write-up

A ready-to-use template is available at [`_templates/writeup.md`](_templates/writeup.md).

1. Copy [`_templates/writeup.md`](_templates/writeup.md) into [`_posts/`](_posts/) following Jekyll's naming convention:

   ```text
   _posts/YYYY-MM-DD-platform-challenge.md
   ```

2. Fill in the YAML front matter using one of the exact category names from [`_data/categories.yml`](_data/categories.yml) and the platform logo:

   ```yaml
   ---
   title: "[Root-Me] Reverse - Challenge Name"
   date: 2026-12-21 12:00:00 +0100
   categories: [Reverse, Root-Me]
   tags: [root-me, reverse-engineering, elf, linux]
   image:
     path: /assets/post/root-me/icon.svg
     alt: Root-Me Logo
   ---
   ```

   - The title includes the platform group (`[Root-Me]`, `[HTB]`, `[TryHackMe]`, etc.).
   - The first value in `categories` (`Reverse`) maps to the top-level category card.
   - An optional second value (`Root-Me`, `Hack The Box`, `TryHackMe`) automatically creates a collapsible sub-category.
   - Use lowercase, descriptive `tags` for tools, protocols, and techniques (displayed at the bottom of the post).
   - Available platform logos:
     - `/assets/post/root-me/icon.svg`
     - `/assets/post/htb/icon.svg`
     - `/assets/post/thm/icon.png`

3. Follow the section structure inside the post:
   - Short intro summary
   - `## Challenge Name`
   - **Goal** (brief explanation of what to find/solve)
   - **Tools used**
   - **Solution** (step-by-step commands, plain `text` output blocks, and screenshots)
   - `## Alternative Solutions`
   - `## Key Takeaways` / `## Security Notes`
   - `## Flag` (highlighted with a Chirpy `{: .prompt-tip }` callout)

4. Commit and push to `main`. GitHub Actions will automatically build, validate, and deploy the site.

---

## Adding a New Cheatsheet Page

Create a Markdown file inside [`_cheatsheets/`](_cheatsheets/) (for example `_cheatsheets/sqlmap.md`):

````markdown
---
title: Tool Name
domain: Web
icon: fas fa-terminal
description: Short description displayed on the Cheatsheets index card.
order: 15
---

[← Back to Cheatsheets](/cheatsheets/)

## Section Title

Short explanation of what the command does:

```text
$ tool --flag target
Sample preview of the output...
```
````

It will automatically appear on `/cheatsheets/` and be published at `/cheatsheets/<filename>/`.

---

## Deployment

Deployment is fully automated via GitHub Actions ([`.github/workflows/pages-deploy.yml`](.github/workflows/pages-deploy.yml)):

1. On every push to `main` (ignoring `.gitignore`, `README.md`, and `LICENSE`), the workflow builds the site with `JEKYLL_ENV=production`.
2. It runs [`html-proofer`](https://github.com/gjtorikian/html-proofer) to catch broken internal links or malformed HTML (empty predefined categories render as plain text instead of links specifically to keep CI passing).
3. The built artifact is published directly to **GitHub Pages**.

---

## Disclaimer

All write-ups and cheatsheets in this repository are published strictly for **educational purposes** and relate to authorized CTF platforms and practice environments.

## License

This repository is licensed under the [MIT License](LICENSE).
