---
title: "[Root-Me] Web - Javascript - Native code"
date: 2026-12-21 12:30:00 +0100
categories: [Web, Root-Me]
tags: [root-me, web, web-client, javascript, obfuscation, jjencode, deobfuscation, devtools]
image:
  path: /assets/post/root-me/icon.svg
  alt: Root-Me Logo
---

A write-up for the **Javascript - Native code** challenge from [Root-Me](https://www.root-me.org/en/Challenges/Web-Client/Javascript-Native-code) (Web - Client category).

## Javascript - Native code

**Goal**  
Viewing the source of this challenge reveals a dense wall of bizarre JavaScript symbols and accented letters (`É`, `ó`, `þ`, `[]`, `-~-~[]`, etc. — a classic **JJEncode / JSFuck-style** obfuscation) that constructs a dynamic anonymous function via the `Function` constructor and immediately executes it with a trailing `()`.

Our goal is to deobfuscate the generated function without manually tracing every symbol and extract the hidden password.

**Tools used**
- Browser DevTools Console (or Node.js)
- DevTools Debugger *(alternative)*

**Solution**

1. **Understand the structure of JJEncode / Function-constructor obfuscation**

   Obfuscators like JJEncode, AAEncode, and JSFuck rely on JavaScript type coercion (`![]`, `~[]`, `+[]`) to build a string of JS source code, pass that string to `[]["constructor"]["constructor"](code)` (which resolves to `Function(code)`), and finally invoke the resulting function with a trailing `()`:

   ```javascript
   /* ...obfuscated payload building Function("...")... */ ()
   ```

2. **Strip the trailing `()` and call `.toString()`**

   Copy the entire obfuscated expression from the page source, **remove the final `()`** (so the dynamically created function is *returned* instead of executed), and append `.toString()` in the browser console:

   ```javascript
   ( /* ...entire obfuscated payload without final ()... */ ).toString()
   ```

   JavaScript immediately prints the completely deobfuscated function source:

   ```javascript
   function anonymous(
   ) {
     a = prompt('Entrez le mot de passe');
     if (a == 'toto123lol') {
       alert('bravo');
     } else {
       alert('fail...');
     }
   }
   ```

   The password checked against the prompt input is **`toto123lol`**.

## Alternative Solutions

- **Override `Function.prototype.constructor` (or `eval`)**: If an obfuscated script hides its invocation deep inside nested expressions instead of a clean trailing `()`, monkey-patch `Function` before pasting the code in a blank tab or Node.js sandbox so it logs the source string instead of running it:
  ```javascript
  const orig = Function;
  window.Function = function(...args) {
    console.log("DEOBFUSCATED:\n", args.join("\n"));
    return () => {};
  };
  ```
- **DevTools Debugger (`Sources` → Break on `prompt`)**: Open DevTools, enable an Event Listener or run `debug(window.prompt)` in the console, trigger the script, and inspect the anonymous VM script tab in the **Call Stack** — the browser automatically displays the deobfuscated anonymous function source!
- **Online deobfuscators**: Tools like [de4js](https://lelinhtinh.github.io/de4js/) automatically recognize JJEncode/AAEncode/JSFuck payloads and unwrap them in one click.

## Key Takeaways

- Regardless of how unreadable JJEncode, AAEncode, or JSFuck looks, it ultimately must hand plain JavaScript code to `Function(...)` or `eval(...)` for the engine to run it.
- Replacing the final `()` with `.toString()` is one of the fastest, cleanest deobfuscation tricks in Web-Client CTFs.

## Flag

> `toto123lol`
{: .prompt-tip }
