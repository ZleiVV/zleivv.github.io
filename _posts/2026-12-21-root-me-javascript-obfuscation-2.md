---
title: "[Root-Me] Web - Javascript - Obfuscation 2"
date: 2026-12-21 12:25:00 +0100
categories: [Web, Root-Me]
tags: [root-me, web, web-client, javascript, obfuscation, unescape, fromcharcode, devtools]
image:
  path: /assets/post/root-me/icon.svg
  alt: Root-Me Logo
---

A write-up for the **Javascript - Obfuscation 2** challenge from [Root-Me](https://www.root-me.org/en/Challenges/Web-Client/Javascript-Obfuscation-2) (Web - Client category).

## Javascript - Obfuscation 2

**Goal**  
Building on *Javascript - Obfuscation 1*, this challenge nests **multiple layers of URL-encoding (`unescape`)** around a `String.fromCharCode(...)` call inside the page's JavaScript. Our goal is to peel back each obfuscation layer safely and recover the password.

**Tools used**
- Browser DevTools Console (or Node.js)
- `python3` / `CyberChef` *(alternatives)*

**Solution**

1. **Inspect the obfuscated JavaScript**

   Viewing the page source (`Ctrl+U`) reveals a doubly percent-encoded string passed to `unescape`:

   ```javascript
   pass = unescape("unescape%28%22String.fromCharCode%2528104%252C68%252C117%252C102%252C106%252C100%252C107%252C105%252C49%252C53%252C54%2529%22%29");
   ```

   Notice `%2528` (`%25` decodes to `%`, leaving `%28`, which then decodes to `(`) — a classic sign of **double URL encoding**!

2. **Peel the layers step by step in the Console**

   Layer 1 — first `unescape`:

   ```javascript
   unescape('unescape%28%22String.fromCharCode%2528104%252C68%252C117%252C102%252C106%252C100%252C107%252C105%252C49%252C53%252C54%2529%22%29')
   // 'unescape("String.fromCharCode%28104%2C68%2C117%2C102%2C106%2C100%2C107%2C105%2C49%2C53%2C54%29")'
   ```

   Layer 2 — second `unescape`:

   ```javascript
   unescape("String.fromCharCode%28104%2C68%2C117%2C102%2C106%2C100%2C107%2C105%2C49%2C53%2C54%29")
   // 'String.fromCharCode(104,68,117,102,106,100,107,105,49,53,54)'
   ```

   Layer 3 — evaluate `String.fromCharCode(...)`:

   ```javascript
   String.fromCharCode(104,68,117,102,106,100,107,105,49,53,54)
   // 'hDufjdki156'
   ```

## Alternative Solutions

- **Pure-Python multi-layer decoder (safe — zero `eval`)**:
  ```python
  import re
  from urllib.parse import unquote

  s = 'unescape%28%22String.fromCharCode%2528104%252C68%252C117%252C102%252C106%252C100%252C107%252C105%252C49%252C53%252C54%2529%22%29'
  decoded = unquote(unquote(s))
  nums = [int(n) for n in re.findall(r"\d+", decoded)]
  print("".join(chr(n) for n in nums))
  # hDufjdki156
  ```
- **Node.js CLI one-liner**:
  ```text
  $ node -e "console.log(String.fromCharCode(104,68,117,102,106,100,107,105,49,53,54))"
  hDufjdki156
  ```
- **CyberChef**: Chain **URL Decode** → **URL Decode** → **From Charcode** (base 10, delimiter comma) to unwrap all three layers visually.

## Key Takeaways

- Always decode obfuscated scripts layer by layer with `console.log()` (or Python) rather than calling `eval()` blindly, especially on untrusted code.
- Seeing `%25XX` in any web payload is an instant giveaway of **double URL encoding**.

## Flag

> `hDufjdki156`
{: .prompt-tip }
