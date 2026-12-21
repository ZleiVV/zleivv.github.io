---
title: "[Root-Me] Web - HTML - Source code"
date: 2026-12-21 13:00:00 +0100
categories: [Web, Root-Me]
tags: [root-me, web, web-server, html, source-code, comments, devtools, curl]
image:
  path: /assets/post/root-me/icon.svg
  alt: Root-Me Logo
---

A write-up for the **HTML - Source code** challenge from [Root-Me](https://www.root-me.org/en/Challenges/Web-Server/HTML-Source-code) (Web - Server category).

## HTML - Source code

**Goal**  
The challenge hint reads *"Don't search too far."* Opening the challenge displays a simple login prompt. Our goal is to inspect the page's HTML source code to uncover information accidentally left behind by the developer.

**Tools used**
- Browser View Source (`Ctrl+U`) / DevTools
- `curl` *(alternative)*

**Solution**

1. **View the HTML source**

   Press `Ctrl+U` (or right-click → **View Page Source**) on the challenge page (`http://challenge01.root-me.org/web-serveur/ch1/`). Inside the `<form>` element, an HTML comment was left directly in production:

   ```html
   <!--
     Je crois que c'est vraiment trop simple là !
     It's really too easy !
     password : nZ^&@q5&sjJHev0
   -->
   ```

2. **Extract the flag**

   The comment directly discloses the validation password: **`nZ^&@q5&sjJHev0`**.

## Alternative Solutions

- **CLI inspection with `curl`**:
  ```text
  $ curl -s http://challenge01.root-me.org/web-serveur/ch1/ | grep -i -C 3 "password"
  ```
- **DevTools Console (extract all HTML comments on any page)**:
  ```javascript
  const iter = document.createNodeIterator(document, NodeFilter.SHOW_COMMENT);
  let node;
  while ((node = iter.nextNode())) console.log(node.nodeValue.trim());
  ```

## Security Notes

- Never leave credentials, internal URLs, debug notes, or TODOs in HTML comments — anything rendered in the response body is visible to every visitor. Strip comments during build/templating or use server-side comments (e.g. PHP `/* ... */`) that are never emitted to the client.

## Flag

> `nZ^&@q5&sjJHev0`
{: .prompt-tip }
