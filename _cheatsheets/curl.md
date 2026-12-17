---
title: curl
domain: Web
icon: fas fa-globe
description: Crafting HTTP requests, inspecting headers, cookies, redirects, and JSON APIs.
order: 5
---

[← Back to Cheatsheets](/cheatsheets/)

## Inspect Response Headers & Body

Include HTTP response headers (`-i`) in silent mode (`-s`):

```text
$ curl -i -s http://target.local/
HTTP/1.1 200 OK
Server: Werkzeug/3.0.1 Python/3.11.6
X-Hint: check /robots.txt
Content-Type: text/html; charset=utf-8

<h1>Welcome</h1>
```

## Headers Only (HEAD Request)

Quickly inspect status code, cookies, and custom headers without downloading the body:

```text
$ curl -I -s http://target.local/admin
HTTP/1.1 302 FOUND
Location: /login
Set-Cookie: session=eyJyb2xlIjoiZ3Vlc3QifQ==; HttpOnly; Path=/
```

## Follow Redirects & Verbose Trace

See every request header, redirect hop, and TLS handshake detail:

```text
$ curl -v -L http://target.local/old
> GET /old HTTP/1.1
< HTTP/1.1 301 Moved Permanently
< Location: /new
> GET /new HTTP/1.1
< HTTP/1.1 200 OK
```

## Send a POST Request (Form Data)

Submit URL-encoded form parameters:

```text
$ curl -s -X POST http://target.local/login -d "user=admin&pass=test"
{"status": "invalid credentials"}
```

## Send a POST Request (JSON Body)

Interact with REST/JSON APIs:

```text
$ curl -s -X POST http://target.local/api/check \
  -H "Content-Type: application/json" \
  -d '{"role":"user","id":1}'
{"ok": true, "message": "Access granted"}
```

## Send Custom Headers & Cookies

Test authentication tokens, spoofed headers, or modified session cookies:

```text
$ curl -s -H "X-Forwarded-For: 127.0.0.1" -b "role=admin" http://target.local/panel
Welcome back, admin!
```

## Save & Reuse Cookies Across Requests

Store cookies in `cookies.txt` (`-c`) and send them back (`-b`):

```text
$ curl -s -c cookies.txt -d "user=guest&pass=guest" http://target.local/login
$ curl -s -b cookies.txt http://target.local/profile
Logged in as: guest
```
