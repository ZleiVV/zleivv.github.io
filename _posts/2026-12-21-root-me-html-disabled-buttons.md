---
title: "[Root-Me] Web - HTML - disabled buttons"
date: 2026-12-21 12:00:00 +0100
categories: [Web, Root-Me]
tags: [root-me, web, web-client, html, devtools, curl, dom]
image:
  path: /assets/post/root-me/icon.svg
  alt: Root-Me Logo
---

A write-up for the **HTML - disabled buttons** challenge from [Root-Me](https://www.root-me.org/en/Challenges/Web-Client/HTML-disabled-buttons) (Web - Client category).

## HTML - disabled buttons

**Goal**  
Opening the challenge page displays a form with a disabled text input and a disabled submit button. Because HTML attributes like `disabled` or `readonly` are enforced **solely by the browser** (client-side), anyone can modify the DOM or send the HTTP POST request directly. Our goal is to bypass the disabled form controls and submit the form to obtain the flag.

**Tools used**
- Browser Developer Tools (Inspector / Console)
- `curl` / Burp Suite *(alternatives)*

**Solution**

1. **Inspect the HTML form**

   Open DevTools (`F12` → **Elements** / **Inspector**) and locate the form:

   ```html
   <form name="authform" action="" method="POST">
     <input disabled="disabled" type="text" name="auth-login" value="" />
     <input disabled="disabled" type="submit" value="Member access" name="authbutton" />
   </form>
   ```

2. **Remove the `disabled` attributes**

   Double-click both `disabled="disabled"` attributes in the Inspector and delete them. Both the text field and the submit button immediately become active.

3. **Submit the form**

   Type any text into the input field and click **Member access**. The server processes the POST submission and responds with the validation flag: **`HTMLCantStopYou`**.

## Alternative Solutions

- **Browser Console one-liner**: Enable all disabled elements on the page via JavaScript:
  ```javascript
  document.querySelectorAll('[disabled]').forEach(el => el.removeAttribute('disabled'));
  ```
- **Skip the browser completely with `curl`**: Since the server only checks for the POST parameter, you can send the HTTP request directly from the command line:
  ```text
  $ curl -s -X POST "http://challenge01.root-me.org/web-client/ch25/" -d "auth-login=test&authbutton=Member+access"
  ```
- **Intercept and replay with Burp Suite / OWASP ZAP**: Send a raw `POST` request with `auth-login=anything` via Repeater without ever touching the DOM.

## Security Notes

- Client-side HTML attributes (`disabled`, `readonly`, `maxlength`, `hidden`, `pattern`) are **UX helpers, never security controls**. Always enforce authorization and input validation on the server side.

## Flag

> `HTMLCantStopYou`
{: .prompt-tip }
