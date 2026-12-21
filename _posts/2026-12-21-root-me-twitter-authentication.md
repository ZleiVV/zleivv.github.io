---
title: "[Root-Me] Network - Twitter authentication"
date: 2026-12-21 11:15:00 +0100
categories: [Network, Root-Me]
tags: [root-me, network, http, basic-auth, base64, pcap, wireshark, tshark]
image:
  path: /assets/post/root-me/icon.svg
  alt: Root-Me Logo
---

A write-up for the **Twitter authentication** challenge from [Root-Me](https://www.root-me.org/en/Challenges/Network/Twitter-authentication) (Network category).

## Twitter authentication

**Goal**  
We are given a packet capture (`ch3.pcap`) containing a captured Twitter API authentication request from the era when Twitter's API still supported HTTP Basic Authentication over unencrypted HTTP. Our goal is to extract the password used during authentication.

**Tools used**
- `tshark` / `Wireshark` — inspect the HTTP request headers
- `base64` — decode the HTTP Basic Auth token

**Solution**

1. **Inspect the HTTP packets with `tshark`**

   Extract the HTTP `Authorization` header directly using `tshark`:

   ```text
   $ tshark -r ch3.pcap -Y http.authorization -T fields -e http.authorization
   Basic dXNlcm5hbWU6cGFzc3dvcmQ=
   ```

   *(Note: Wireshark's HTTP dissector even decodes the `Credentials:` field automatically when viewing packet details with `-V` or in the GUI!)*

2. **Decode the Base64 Basic Auth value**

   ```text
   $ echo "dXNlcm5hbWU6cGFzc3dvcmQ=" | base64 -d && echo
   username:password
   ```

   The credential pair is `username:password`, so the user's password is **`password`**.

## Alternative Solutions

- **Wireshark built-in decoding**: Open `ch3.pcap` in Wireshark, click the HTTP packet, expand **Hypertext Transfer Protocol → Authorization: Basic ...**, and read the automatically decoded `Credentials: username:password` line directly — no manual Base64 decoding required.
- **`tshark` verbose HTTP dump**:
  ```text
  $ tshark -r ch3.pcap -Y http -V | grep -i -A 2 "Authorization"
  ```
- **Quick `strings` inspection**:
  ```text
  $ strings ch3.pcap | grep -i "Authorization:"
  ```

## Security Notes

- Sending `Authorization: Basic` over plain HTTP exposes credentials to passive eavesdroppers. Always enforce **HTTPS (TLS)** and modern token-based authentication flows such as **OAuth 2.0**.

## Flag

> `password`
{: .prompt-tip }
