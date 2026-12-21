---
title: Browser DevTools & JS Deobfuscation
domain: Web
icon: fab fa-js-square
description: Inspecting client-side JS, deobfuscating payloads, extracting Webpack source maps, and DOM tweaks.
order: 15
---

[← Back to Cheatsheets](/cheatsheets/)

## Enable Disabled HTML Inputs & Buttons

Remove client-side `disabled` attributes from all form controls in the DevTools Console:

```text
> document.querySelectorAll('[disabled]').forEach(el => el.removeAttribute('disabled'))
undefined
```

## Dump All HTML Comments on a Page

Quickly surface developer notes or credentials hidden in `<!-- ... -->` comments:

```text
> const it = document.createNodeIterator(document, NodeFilter.SHOW_COMMENT);
> for (let n; (n = it.nextNode()); ) console.log(n.nodeValue.trim());
password : nZ^&@q5&sjJHev0
```

## Print a Client-Side Function's Source

Read the implementation of a global handler (e.g. `Login` or `connexion`) without hunting through script files:

```text
> Login.toString()
"function Login() { ... if (pseudo == \"4dm1n\" && password == \"sh.org\") ... }"
```

## Decode URL-Encoded & `fromCharCode` Strings

Unwrap `unescape()` / `decodeURIComponent()` layers and decimal character-code arrays safely:

```text
> unescape('%63%70%61%73%62%69%65%6e%64%75%72%70%61%73%73%77%6f%72%64')
"cpasbiendurpassword"

> String.fromCharCode(104,68,117,102,106,100,107,105,49,53,54)
"hDufjdki156"
```

## Unwrap JJEncode / `Function(...)()` Payloads

Remove the final `()` execution suffix and call `.toString()` so the engine prints the deobfuscated function instead of running it:

```text
> ( /* obfuscated payload without trailing () */ ).toString()
"function anonymous() { a = prompt('...'); if (a == 'toto123lol') ... }"
```

## Extract Original Code from Webpack Source Maps (`.js.map`)

Check the end of minified bundles for `//# sourceMappingURL=...`, then dump all original sources with `curl` + `jq`:

```text
$ curl -s http://target.local/static/js/app.hash.js | tail -n 2
//# sourceMappingURL=app.hash.js.map

$ curl -s http://target.local/static/js/app.hash.js.map | jq -r '.sources[]'
webpack:///src/App.vue
webpack:///src/components/HiddenComponent.vue

$ curl -s http://target.local/static/js/app.hash.js.map | jq -r '.sourcesContent[]' | grep -i -C 2 "flag"
// Here is your flag : ...
```

## Override `User-Agent` or Disable JS in DevTools

Use the DevTools Command Menu (`Ctrl+Shift+P`):

```text
Ctrl+Shift+P -> "Show Network conditions" -> Uncheck "Use browser default" -> Set User-Agent
Ctrl+Shift+P -> "Disable JavaScript"      -> Bypass blocking prompt()/alert() popups
```
