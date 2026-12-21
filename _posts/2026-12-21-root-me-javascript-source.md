---
title: "[Root-Me] Web - Javascript - Source"
date: 2026-12-21 12:10:00 +0100
categories: [Web, Root-Me]
tags: [root-me, web, web-client, javascript, source-code, devtools, curl]
image:
  path: /assets/post/root-me/icon.svg
  alt: Root-Me Logo
---

A write-up for the **Javascript - Source** challenge from [Root-Me](https://www.root-me.org/en/Challenges/Web-Client/Javascript-Source) (Web - Client category).

## Javascript - Source

**Goal**  
Opening the challenge triggers a JavaScript `prompt()` dialog asking for a password. Because the validation logic lives inside an inline `<script>` tag in the HTML document, our goal is to inspect the page source and extract the hardcoded password.

**Tools used**
- Browser View Source (`Ctrl+U`) / DevTools
- `curl` *(alternative)*

**Solution**

1. **Dismiss the prompt and view the page source**

   Click **Cancel** on the `prompt()` popup (if you cannot right-click, use `Ctrl+U` or prepend `view-source:` to the URL in the address bar).

2. **Read the inline `<script>` block**

   Inside the HTML source, the `login()` function compares the user's input directly against a hardcoded string:

   ```javascript
   function login() {
     pass = prompt("Entrez le mot de passe / Enter password");
     if (pass == "123456azerty") {
       alert("Mot de passe accepté, vous pouvez valider le challenge avec ce mot de passe.\nYou can validate the challenge using this password.");
     } else {
       alert("Mauvais mot de passe / wrong password");
     }
   }
   ```

   The validation password is **`123456azerty`**.

## Alternative Solutions

- **Avoid the blocking `prompt()` completely using `curl`**:
  ```text
  $ curl -s http://challenge01.root-me.org/web-client/ch1/ | grep -A 8 "function login"
  ```
- **Disable JavaScript in DevTools** (`Ctrl+Shift+P` → *Disable JavaScript*) or use `view-source:` so modal popups never block inspection.
- **DevTools Console**: After dismissing the prompt, run `login.toString()` to print the function body directly.

## Security Notes

- Inline JavaScript is downloaded as plain text in the HTTP response body. Any secrets, API keys, or access checks placed inside browser scripts are immediately exposed.

## Flag

> `123456azerty`
{: .prompt-tip }
