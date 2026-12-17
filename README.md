# ZleiVv — CTF Write-ups

[![Live Site](https://img.shields.io/badge/site-zleivv.github.io-blue?logo=githubpages)](https://zleivv.github.io)
[![Theme](https://img.shields.io/badge/theme-Chirpy-informational?logo=jekyll)](https://github.com/cotes2020/jekyll-theme-chirpy)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

A personal repository and static website hosting **CTF (Capture The Flag) write-ups** and **tool cheatsheets** written in **English**.

Built with [Jekyll](https://jekyllrb.com/) and the [Chirpy](https://github.com/cotes2020/jekyll-theme-chirpy) theme, this site serves as a structured knowledge base documenting solved challenges, methodologies, CLI references, and lessons learned across cybersecurity domains.

**Live site:** <https://zleivv.github.io>

---

## Purpose

The goal of this project is to keep a clean, searchable, and chronological archive of cybersecurity challenges I have completed (such as [Root-Me](https://www.root-me.org/), [Hack The Box](https://www.hackthebox.com/), [TryHackMe](https://tryhackme.com/), and other CTF platforms), paired with quick-reference tool cheatsheets. Each write-up focuses on explaining:

- The context and objective of the challenge
- The tools used for analysis and solving
- Step-by-step reconnaissance, methodology, commands, and screenshots
- The final flag and key takeaways

---

## Site Navigation

The site is organized into six main sections in the left sidebar, along with global **Search** in the top bar, a **Theme Switcher** (`Light` / `Dark` / `System`), and quick links to **GitHub**, **X**, **Hack The Box**, and **Root-Me** at the bottom left.

### Home
The landing page displays the **latest activity** — newly published write-ups in reverse chronological order so recent additions are immediately accessible.

### Categories
Write-ups are grouped into **14 predefined CTF categories**:

| Category | Description |
| :--- | :--- |
| **Blockchain** | Smart contracts, Solidity, EVM, and Web3 security challenges |
| **Cryptography** | Classical and modern cryptography, ciphers, hashing, and attacks |
| **Forensic** | Disk images, memory dumps, logs, and digital artifact analysis |
| **Hardware** | Embedded systems, firmware, JTAG/UART, and signal analysis |
| **Misc** | Miscellaneous, logic, scripting, and unconventional CTF challenges |
| **Mobile** | Android (APK) and iOS reverse engineering and mobile security |
| **Network** | Packet captures (`.pcap`), protocols, traffic analysis, and sniffing |
| **OSINT** | Open-source intelligence, geolocation, and public data investigation |
| **Programming** | Algorithmic and automation challenges requiring code |
| **Pwn** | Binary exploitation, memory corruption, and low-level exploitation |
| **Reverse** | Reverse engineering, cracking, binary analysis, and patching |
| **Steganography** | Hidden data in images, audio, documents, and other media |
| **System** | Linux/Windows administration, privileges, and system security |
| **Web** | Client-side and server-side web vulnerabilities (XSS, SQLi, SSRF, etc.) |

> All 14 categories are always displayed on the **Categories** page — even when they currently contain `0 posts`. Once a write-up is published in a category, it automatically turns into a clickable link with an updated post count and optional sub-categories (such as `Root-Me`, `Hack The Box`, `TryHackMe`).

### Tags
While categories define the broad domain of a challenge, **Tags** provide fine-grained technical labels (for example: `root-me`, `linux`, `network`, `wireshark`, `pcap`, `elf`, `x86`, `strings`, `reverse-engineering`, `python`, `crypto`, etc.). They are displayed at the bottom of each write-up and make it easy to filter related posts across categories.

### Archives
A chronological **timeline** listing every write-up organized by year and publication date.

### Cheatsheets
An interactive **CTF tool reference page** (`/cheatsheets/`) featuring:
- **Live search bar** to filter tools or specific CLI commands instantly
- **Domain filter pills** (`Network`, `Web`, `Reverse & Pwn`, `Crypto`, `Forensic & Stego`, `Linux`)
- **Collapsible tool cards** (`Nmap`, `Wireshark / tshark`, `Netcat / Socat`, `ffuf / Gobuster`, `curl`, `file / strings / checksec`, `objdump / readelf / ltrace / strace`, `GDB / pwndbg`, `Hashcat & John the Ripper`, `OpenSSL & Encoding`, `Binwalk / Foremost`, `ExifTool / Steghide / zsteg`, `Volatility 3`, `Linux System Inspection`)
- **One-click copy buttons** on every command

All cheatsheets are driven by [`_data/cheatsheets.yml`](_data/cheatsheets.yml), making it easy to add new tools or commands without editing HTML.

### About
Currently left empty / work in progress.

---

## Features

- **Dark / Light / System mode**: full theme switcher in the bottom-left sidebar dropdown (Chirpy v7.6+)
- **Custom CTF sidebar branding**: official Hack The Box cube SVG and official Root-Me skull SVG links
- **Theme-aware UI**: custom contrast styling so categories and cheatsheets remain clearly readable in both light and dark modes
- **Full-text search**: built-in client-side search bar across write-ups
- **Responsive layout**: designed for both desktop and mobile reading

---

## Repository Structure

```text
.
├── _config.yml                      # Site metadata, title, URL, social links, and theme settings
├── _data/
│   ├── categories.yml               # Predefined list of the 14 English CTF categories and icons
│   ├── cheatsheets.yml              # Structured YAML database of CTF tool cheatsheets
│   ├── contact.yml                  # Sidebar social/contact icon links (GitHub, X, HTB, Root-Me)
│   └── share.yml                    # Share buttons configuration for posts
├── _includes/
│   ├── icons/                       # Custom inline SVG logos (hackthebox.svg, rootme.svg)
│   └── sidebar.html                 # Customized Chirpy sidebar rendering custom SVG icons
├── _layouts/
│   ├── categories.html              # Custom Chirpy layout displaying empty predefined categories cleanly
│   └── cheatsheets.html             # Interactive Cheatsheets page layout (search, domain filters, copy)
├── _posts/                          # Published CTF write-ups (YYYY-MM-DD-platform-challenge.md)
├── _tabs/                           # Sidebar navigation pages (categories, tags, archives, cheatsheets, about)
├── _templates/
│   └── writeup.md                   # Reusable write-up template
├── assets/
│   ├── css/jekyll-theme-chirpy.scss # Custom SCSS overrides (sidebar logos, cheatsheets styling)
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
   date: 2026-12-15 12:00:00 +0100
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
   - **Goal** (brief explanation of what to find/exploit)
   - **Tools used**
   - **Solution** (step-by-step commands, plain `text` output blocks, and screenshots)
   - `## Flag` (highlighted with a Chirpy `{: .prompt-tip }` callout)

4. Commit and push to `main`. GitHub Actions will automatically build, validate, and deploy the site.

---

## Adding a New Cheatsheet

To add a new tool or command to the **Cheatsheets** page, edit [`_data/cheatsheets.yml`](_data/cheatsheets.yml) and append an entry:

```yaml
- name: Tool Name
  domain: Network
  icon: fas fa-terminal
  description: Short description of what the tool is used for.
  commands:
    - label: What this command does
      cmd: "tool --flag <TARGET>"
```

The page will automatically update its domain counters, filter pills, search index, and copy buttons on the next build.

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
