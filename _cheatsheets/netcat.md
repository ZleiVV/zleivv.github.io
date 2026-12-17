---
title: Netcat / Socat
domain: Network
icon: fas fa-plug
description: Connecting to remote CTF TCP/UDP/TLS services, banner grabbing, and file transfer.
order: 3
---

[← Back to Cheatsheets](/cheatsheets/)

## Connect to a Remote TCP Challenge

Interact directly with a text-based CTF service:

```text
$ nc challenge.ctf.local 1337
Welcome to the Math Challenge!
What is 42 * 17? >
```

## Start a Local TCP Listener

Listen verbosely on a port without DNS resolution:

```text
$ nc -lvnp 4444
listening on [any] 4444 ...
connect to [127.0.0.1] from (UNKNOWN) [127.0.0.1] 51822
```

## Banner Grabbing with Timeout

Grab a service banner cleanly and exit after 3 seconds:

```text
$ nc -vn -w 3 10.10.10.10 22
(UNKNOWN) [10.10.10.10] 22 (ssh) open
SSH-2.0-OpenSSH_8.9p1 Ubuntu-3ubuntu0.6
```

## Send a Raw HTTP Request

Manually test an HTTP endpoint when you want full control over raw headers:

```text
$ printf "GET / HTTP/1.1\r\nHost: target.local\r\n\r\n" | nc target.local 80
HTTP/1.1 200 OK
Server: nginx/1.24.0
Content-Type: text/html
...
```

## Connect to a TLS / SSL Service with Socat

Interact with an encrypted CTF port just like plain `nc`:

```text
$ socat - OPENSSL:challenge.ctf.local:4433,verify=0
Connected to TLS challenge server.
Enter token:
```

## Transfer a File Between Two Machines

Receiver listens and writes to a file; sender streams the file:

```text
# Receiver
$ nc -lvnp 9000 > received.bin

# Sender
$ nc -w 3 10.10.10.5 9000 < payload.bin
```
