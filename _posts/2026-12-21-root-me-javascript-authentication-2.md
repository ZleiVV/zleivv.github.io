---
title: "[Root-Me] Web - Javascript - Authentication 2"
date: 2026-12-21 12:15:00 +0100
categories: [Web, Root-Me]
tags: [root-me, web, web-client, javascript, authentication, source-code, devtools]
image:
  path: /assets/post/root-me/icon.svg
  alt: Root-Me Logo
---

A write-up for the **Javascript - Authentication 2** challenge from [Root-Me](https://www.root-me.org/en/Challenges/Web-Client/Javascript-Authentication-2) (Web - Client category).

## Javascript - Authentication 2

**Goal**  
Clicking the **Login** button prompts for a username and password. Just like *Javascript - Authentication*, the verification is handled client-side in an external script (`login.js`), this time storing the valid credential pair in an array split on `:`. Our goal is to inspect `login.js` and extract the password.

**Tools used**
- Browser DevTools (**Sources** / **Network** tab)
- `curl` *(alternative)*

**Solution**

1. **Locate the external script**

   Viewing the HTML source (`Ctrl+U`) reveals a reference to `login.js`:

   ```html
   <script type="text/javascript" src="login.js"></script>
   ```

2. **Analyze `login.js`**

   Opening `login.js` shows the `connexion()` function holding an array `TheLists` containing the valid `username:password` pair:

   ```javascript
   function connexion() {
     var username = prompt("Username :", "");
     var password = prompt("Password :", "");
     var TheLists = ["GOD:HIDDEN"];
     for (var i = 0; i < TheLists.length; i++) {
       var TheSplit = TheLists[i].split(":");
       if (username == TheSplit[0] && password == TheSplit[1]) {
         alert("Vous pouvez valider le challenge avec ce mot de passe");
         return;
       }
     }
     alert("Wrong password");
   }
   ```

   Splitting `"GOD:HIDDEN"` on `:` gives:
   - **Username:** `GOD`
   - **Password (Flag):** `HIDDEN`

## Alternative Solutions

- **Fetch `login.js` directly with `curl`**:
  ```text
  $ curl -s http://challenge01.root-me.org/web-client/ch11/login.js
  ```
- **Console inspection**: Open the browser console and run `connexion.toString()` to dump the function source without opening any extra files.

## Security Notes

- Storing a list of allowed credentials inside a client-side JavaScript array — even split or structured differently — still ships every valid username and password directly to the attacker's browser.

## Flag

> `HIDDEN`
{: .prompt-tip }
