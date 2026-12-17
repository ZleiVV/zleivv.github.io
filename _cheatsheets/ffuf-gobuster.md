---
title: ffuf / Gobuster
domain: Web
icon: fas fa-folder-open
description: Fast directory, file, extension, and virtual host discovery for web CTFs.
order: 4
---

[← Back to Cheatsheets](/cheatsheets/)

## Basic Directory Discovery (ffuf)

Enumerate common paths and match interesting HTTP status codes:

```text
$ ffuf -u http://target.local/FUZZ -w /usr/share/wordlists/dirb/common.txt -mc 200,301,302,403
admin        [Status: 301, Size: 178, Words: 6, Lines: 8]
backup       [Status: 200, Size: 1024, Words: 95, Lines: 22]
robots.txt   [Status: 200, Size: 68, Words: 9, Lines: 4]
```

## File Discovery with Extensions (ffuf)

Append common web and backup extensions automatically:

```text
$ ffuf -u http://target.local/FUZZ -w /usr/share/wordlists/dirb/common.txt -e .php,.txt,.bak,.zip
config.php.bak  [Status: 200, Size: 412, Words: 38, Lines: 15]
notes.txt       [Status: 200, Size: 84, Words: 14, Lines: 3]
```

## Filter Out Noisy Responses by Size

When a server returns `200 OK` for every unknown path, filter out the default response size (`-fs`):

```text
$ ffuf -u http://target.local/FUZZ -w wordlist.txt -fs 1432
secret-panel  [Status: 200, Size: 3810, Words: 410, Lines: 95]
```

## Virtual Host Discovery (ffuf)

Test `Host:` headers to uncover hidden subdomains on the same IP:

```text
$ ffuf -u http://10.10.10.10 -H "Host: FUZZ.target.local" -w subdomains.txt -fs 2150
dev          [Status: 200, Size: 4820, Words: 512, Lines: 110]
internal     [Status: 403, Size: 277, Words: 20, Lines: 10]
```

## Directory Scan with Gobuster

Alternative classic directory enumerator with file extensions:

```text
$ gobuster dir -u http://target.local -w /usr/share/wordlists/dirb/common.txt -x php,txt,html
/index.html           (Status: 200) [Size: 10918]
/login.php            (Status: 200) [Size: 1420]
/uploads              (Status: 301) [Size: 314] [--> http://target.local/uploads/]
```

## Recursive Directory Scan (ffuf)

Automatically dive into discovered folders up to depth 2:

```text
$ ffuf -u http://target.local/FUZZ -w wordlist.txt -recursion -recursion-depth 2
api          [Status: 301, Size: 162]
api/v1       [Status: 200, Size: 512]
api/v1/debug [Status: 200, Size: 2048]
```
