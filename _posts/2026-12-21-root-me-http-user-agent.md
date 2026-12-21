---
title: "[Root-Me] Web - HTTP - User-agent"
date: 2026-12-21 13:15:00 +0100
categories: [Web, Root-Me]
tags: [root-me, web, web-server, http, headers, user-agent, curl]
image:
  path: /assets/post/root-me/icon.svg
  alt: Root-Me Logo
---

A write-up for the **HTTP - User-agent** challenge from [Root-Me](https://www.root-me.org/en/Challenges/Web-Server/HTTP-User-agent) (Web - Server category).

## HTTP - User-agent

**Goal**  
Opening the challenge page (`http://challenge01.root-me.org/web-serveur/ch2/`) displays an error message stating that your browser's `User-Agent` is not `"admin"`, telling us directly that the application restricts access based on the `User-Agent` HTTP request header.

Our goal is to send an HTTP request with `User-Agent: admin` to access the protected page and obtain the flag.

**Tools used**
- `curl` — override the `User-Agent` header with `-A`
- Browser DevTools (**Network conditions**) / HTTP proxy *(alternatives)*

**Solution**

1. **Inspect the default response**

   ```text
   $ curl -s http://challenge01.root-me.org/web-serveur/ch2/
   Wrong user-agent: curl/... is not the "admin" browser!
   ```

2. **Send a request with `User-Agent: admin`**

   ```text
   $ curl -s -A "admin" http://challenge01.root-me.org/web-serveur/ch2/
   ...
   rr$Li9%L34qd1AAe27
   ```

   The server immediately grants access and prints the validation password: **`rr$Li9%L34qd1AAe27`**.

## Alternative Solutions

- **Browser DevTools (no extra tools required)**: Open Chrome/Edge DevTools (`F12`), press `Ctrl+Shift+P`, search for **Show Network conditions**, uncheck *Use browser default* under **User agent**, type `admin`, and refresh the page (`F5`).
- **Python (`urllib.request`)**:
  ```python
  import urllib.request

  req = urllib.request.Request(
      "http://challenge01.root-me.org/web-serveur/ch2/",
      headers={"User-Agent": "admin"},
  )
  print(urllib.request.urlopen(req).read().decode())
  ```
- **Raw HTTP with Netcat**:
  ```text
  $ printf "GET /web-serveur/ch2/ HTTP/1.1\r\nHost: challenge01.root-me.org\r\nUser-Agent: admin\r\nConnection: close\r\n\r\n" | nc challenge01.root-me.org 80
  ```

## Security Notes

- The `User-Agent` header is completely controlled by the client and takes one flag (`-A`) to spoof. It is useful for analytics or compatibility hints, never for authentication or authorization.

## Flag

> `rr$Li9%L34qd1AAe27`
{: .prompt-tip }
