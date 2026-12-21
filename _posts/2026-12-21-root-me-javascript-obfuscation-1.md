---
title: "[Root-Me] Web - Javascript - Obfuscation 1"
date: 2026-12-21 12:20:00 +0100
categories: [Web, Root-Me]
tags: [root-me, web, web-client, javascript, obfuscation, url-encoding, unescape, devtools]
image:
  path: /assets/post/root-me/icon.svg
  alt: Root-Me Logo
---

A write-up for the **Javascript - Obfuscation 1** challenge from [Root-Me](https://www.root-me.org/en/Challenges/Web-Client/Javascript-Obfuscation-1) (Web - Client category).

## Javascript - Obfuscation 1

**Goal**  
The page asks for a password using JavaScript, but this time the author tried to hide the password in the source code using percent-encoding (`%XX` hex escape sequences) decoded at runtime via JavaScript's `unescape()` function. Our goal is to decode the obfuscated string and retrieve the flag.

**Tools used**
- Browser DevTools Console
- `python3` / `CyberChef` *(alternatives)*

**Solution**

1. **Inspect the HTML source**

   Press `Ctrl+U` (or fetch the page with `curl`) and inspect the `<script>` tag:

   ```javascript
   pass = '%63%70%61%73%62%69%65%6e%64%75%72%70%61%73%73%77%6f%72%64';
   h = window.prompt('Entrez le mot de passe / Enter password');
   if (h == unescape(pass)) {
     alert('Password accepté, vous pouvez valider le challenge avec ce mot de passe.\nYou can validate the challenge using this password.');
   } else {
     alert('Mauvais mot de passe / wrong password');
   }
   ```

   Notice that `%63%70%61%73...` is simply URL/percent-encoded ASCII (`%63` = `'c'`, `%70` = `'p'`, `%61` = `'a'`, ...).

2. **Decode the string in the DevTools Console**

   Open the browser console (`F12` → **Console**) and evaluate `unescape(pass)` (or `decodeURIComponent(pass)`):

   ```javascript
   unescape('%63%70%61%73%62%69%65%6e%64%75%72%70%61%73%73%77%6f%72%64')
   // "cpasbiendurpassword"
   ```

## Alternative Solutions

- **Python (`urllib.parse.unquote`)**:
  ```python
  from urllib.parse import unquote

  print(unquote("%63%70%61%73%62%69%65%6e%64%75%72%70%61%73%73%77%6f%72%64"))
  # cpasbiendurpassword
  ```
- **Linux CLI (`tr` + `xxd`)**: Strip the `%` symbols and decode the raw hex bytes:
  ```text
  $ echo -n '%63%70%61%73%62%69%65%6e%64%75%72%70%61%73%73%77%6f%72%64' | tr -d '%' | xxd -r -p && echo
  cpasbiendurpassword
  ```
- **CyberChef**: Apply the **URL Decode** operation to the encoded string.

## Key Takeaways

- **Obfuscation is not encryption**: if the browser can decode a secret to check it, you can execute the exact same decoding expression in the console (or in Python/Node.js) to read it in clear text.

## Flag

> `cpasbiendurpassword`
{: .prompt-tip }
