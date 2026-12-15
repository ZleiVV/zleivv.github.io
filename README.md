# ZleiVv — CTF Write-ups

[![Live Site](https://img.shields.io/badge/site-zleivv.github.io-blue?logo=githubpages)](https://zleivv.github.io)
[![Theme](https://img.shields.io/badge/theme-Chirpy-informational?logo=jekyll)](https://github.com/cotes2020/jekyll-theme-chirpy)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

A personal repository and static website hosting **CTF (Capture The Flag) write-ups** written in **English**.

Built with [Jekyll](https://jekyllrb.com/) and the [Chirpy](https://github.com/cotes2020/jekyll-theme-chirpy) theme, this site serves as a structured knowledge base documenting solved challenges, methodologies, scripts, and lessons learned across cybersecurity domains.

**Live site:** <https://zleivv.github.io>

---

## Purpose

The goal of this project is to keep a clean, searchable, and chronological archive of cybersecurity challenges I have completed (such as [Root-Me](https://www.root-me.org/) and other CTF platforms). Each write-up focuses on explaining:

- The context and objective of the challenge
- The reconnaissance and analysis steps
- The tools, commands, and scripts used to solve it
- Key takeaways and concepts worth remembering

---

## Site Navigation

The site is organized into five main sections in the left sidebar, along with global **Search** in the top bar and a **Theme Switcher** (`Light` / `Dark` / `System`) at the bottom left.

### Home
The landing page displays the **latest activity** — newly published write-ups in reverse chronological order so recent additions are immediately accessible.

### Categories
Write-ups are grouped into **11 predefined CTF categories** inspired by Root-Me:

| Category | Description |
| :--- | :--- |
| **App - Script** | Shell scripting, sandbox escapes, and scripting-based vulnerabilities |
| **App - System** | Binary exploitation, memory corruption, and Linux/system security |
| **Cracking** | Reverse engineering, binary analysis, and patching |
| **Cryptanalysis** | Classical and modern cryptography, ciphers, hashing, and attacks |
| **Forensic** | Disk images, memory dumps, logs, and artifact analysis |
| **Programming** | Algorithmic and automation challenges requiring code |
| **Realist** | Multi-step, realistic attack scenarios |
| **Network** | Packet captures (`.pcap`), protocols, traffic analysis, and sniffing |
| **Steganography** | Hidden data in images, audio, documents, and other media |
| **Web - Client** | Client-side web vulnerabilities (XSS, CSRF, DOM, JavaScript, etc.) |
| **Web - Server** | Server-side web vulnerabilities (SQLi, SSRF, LFI/RFI, command injection, etc.) |

> All 11 categories are always displayed on the **Categories** page — even when they currently contain `0 posts`. Once a write-up is published in a category, it automatically turns into a clickable link with an updated post count and optional sub-categories.

### Tags
While categories define the broad domain of a challenge, **Tags** provide fine-grained technical labels (for example: `linux`, `network`, `wireshark`, `pcap`, `reverse`, `python`, `crypto`, `sqli`, `xss`, etc.). They make it easy to filter and discover related write-ups across different categories.

### Archives
A chronological **timeline** listing every write-up organized by year and publication date.

### About
Currently left empty / work in progress.

---

## Features

- **Dark / Light / System mode**: full theme switcher in the bottom-left sidebar dropdown (Chirpy v7.6+)
- **Theme-aware categories**: custom contrast styling (`var(--heading-color)`) so category titles remain clearly readable in both light and dark modes
- **Full-text search**: built-in client-side search bar across write-ups
- **RSS feed & SEO metadata**: generated automatically by Jekyll plugins
- **Responsive layout**: designed for both desktop and mobile reading

---

## Repository Structure

```text
.
├── _config.yml                      # Site metadata, title, URL, social links, and theme settings
├── _data/
│   ├── categories.yml               # Predefined list of the 11 English CTF categories and icons
│   ├── contact.yml                  # Sidebar social/contact icon links
│   └── share.yml                    # Share buttons configuration for posts
├── _layouts/
│   └── categories.html              # Custom Chirpy layout displaying empty predefined categories cleanly
├── _posts/                          # Published CTF write-ups (YYYY-MM-DD-title.md)
├── _tabs/                           # Sidebar navigation pages (categories, tags, archives, about)
├── assets/                          # Images, avatars, and media referenced by write-ups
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
   title: "[Root-Me] Network - Challenge Name"
   date: 2026-12-15 12:00:00 +0100
   categories: [Network, Root-Me]
   tags: [root-me, network, wireshark, pcap]
   image:
     path: /assets/post/root-me/icon.svg
     alt: Root-Me Logo
   ---
   ```

   - The title includes the platform group (`[Root-Me]`, `[HTB]`, `[TryHackMe]`, etc.).
   - The first value in `categories` (`Network`) maps to the top-level category card.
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
   - **Solution** (step-by-step commands and reasoning)
   - **Flag**

4. Commit and push to `main`. GitHub Actions will automatically build, validate, and deploy the site.

---

## Deployment

Deployment is fully automated via GitHub Actions ([`.github/workflows/pages-deploy.yml`](.github/workflows/pages-deploy.yml)):

1. On every push to `main` (ignoring `.gitignore`, `README.md`, and `LICENSE`), the workflow builds the site with `JEKYLL_ENV=production`.
2. It runs [`html-proofer`](https://github.com/gjtorikian/html-proofer) to catch broken internal links or malformed HTML (empty predefined categories render as plain text instead of links specifically to keep CI passing).
3. The built artifact is published directly to **GitHub Pages**.

---

## Disclaimer

All write-ups in this repository are published strictly for **educational purposes** and relate to authorized CTF platforms and practice environments.

## License

This repository is licensed under the [MIT License](LICENSE).
