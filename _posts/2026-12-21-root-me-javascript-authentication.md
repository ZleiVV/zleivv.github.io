---
title: "[Root-Me] Web - Javascript - Authentication"
date: 2026-12-21 12:05:00 +0100
categories: [Web, Root-Me]
tags: [root-me, web, web-client, javascript, source-code, authentication, devtools]
image:
  path: /assets/post/root-me/icon.svg
  alt: Root-Me Logo
---

A write-up for the **Javascript - Authentication** challenge from [Root-Me](https://www.root-me.org/en/Challenges/Web-Client/Javascript-Authentication) (Web - Client category).

## Javascript - Authentication

**Goal**  
The challenge presents a login form asking for a username (`pseudo`) and password. Instead of sending credentials to a backend server for verification, the page validates the login using an external **client-side JavaScript** file. Our goal is to locate the script and read the hardcoded credentials.

**Tools used**
- Browser View Source (`Ctrl+U`) / DevTools (**Sources** / **Network** tab)
- `curl` *(alternative)*

**Solution**

1. **Inspect the HTML source**

   Press `Ctrl+U` to view the page source. You will see the login form invoking a JavaScript `Login()` function loaded from an external file named `login.js`:

   ```html
   <script type="text/javascript" src="login.js"></script>
   ```

2. **Read `login.js`**

   Click `login.js` in the page source (or open it in the DevTools **Sources** panel):

   ```javascript
   function Login() {
     var pseudo = document.login.pseudo.value;
     var username = pseudo.toLowerCase();
     var password = document.login.password.value;
     password = password.toLowerCase();
     if (pseudo == "4dm1n" && password == "sh.org") {
       alert("Password accepté, vous pouvez valider le challenge avec ce mot de passe.\nYou can validate the challenge using this password.");
     } else {
       alert("Mauvais mot de passe / wrong password");
     }
   }
   ```

   Both the username (`4dm1n`) and password (`sh.org`) are hardcoded in plain text.

## Alternative Solutions

- **Fetch directly from the terminal with `curl`**:
  ```text
  $ curl -s http://challenge01.root-me.org/web-client/ch9/login.js
  ```
- **Inspect function source in the DevTools Console**: Simply typing `Login.toString()` in the browser console prints the entire function implementation without even navigating to the file.

## Security Notes

- **Never implement authentication in client-side JavaScript.** Every file sent to the browser is fully visible to the user. Authentication must always occur on the server against securely hashed credentials.

## Flag

> `sh.org`
{: .prompt-tip }
