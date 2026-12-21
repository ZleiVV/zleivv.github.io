---
title: "[Root-Me] Web - Javascript - Webpack"
date: 2026-12-21 12:35:00 +0100
categories: [Web, Root-Me]
tags: [root-me, web, web-client, javascript, webpack, sourcemap, vuejs, curl, jq]
image:
  path: /assets/post/root-me/icon.svg
  alt: Root-Me Logo
---

A write-up for the **Javascript - Webpack** challenge from [Root-Me](https://www.root-me.org/en/Challenges/Web-Client/Javascript-Webpack) (Web - Client category).

## Javascript - Webpack

**Goal**  
The challenge is a Vue.js Single Page Application (SPA) bundled with **Webpack**, featuring harmless pages about ducks (`/`, `/duck`, `/duck-mandarin`). Our goal is to audit the bundled frontend assets for leaked source code, hidden routes, or developer comments to recover the flag.

**What are Webpack Source Maps (`.js.map`)?**  
During development, bundlers like Webpack, Vite, and Parcel minify and concatenate dozens of source files into a single production bundle (`app.<hash>.js`). To make stack traces readable when debugging, they often emit **Source Map** files (`.js.map`) containing the **entire original, unminified source code — comments and unused files included**! If left deployed in production, anyone can download them.

**Tools used**
- Browser DevTools (**Sources** tab → `webpack://`)
- `curl` + `jq` *(alternative — CLI extraction)*

**Solution**

1. **Inspect loaded JavaScript bundles**

   Viewing the HTML source (or DevTools **Network** tab) shows three Webpack bundles:

   ```html
   <script src="./static/js/manifest.2ae2e69a05c33dfc65f8.js"></script>
   <script src="./static/js/vendor.458c9f5863b8f28e5570.js"></script>
   <script src="./static/js/app.a92c5074dafac0cb6365.js"></script>
   ```

2. **Check the end of `app.<hash>.js` for a `sourceMappingURL` directive**

   At the bottom of `app.a92c5074dafac0cb6365.js`, Webpack left a source map pointer:

   ```javascript
   //# sourceMappingURL=app.a92c5074dafac0cb6365.js.map
   ```

3. **Browse the reconstructed source tree in DevTools (or fetch the `.map` file)**

   Opening DevTools → **Sources** → **`webpack://` → `src/components/`** reveals a suspicious hidden Vue component:

   - `src/components/Home.vue`
   - `src/components/Duck.vue`
   - `src/components/DuckMandarin.vue`
   - **`src/components/YouWillNotFindThisRouteBecauseItIsHidden.vue`**

   Opening `YouWillNotFindThisRouteBecauseItIsHidden.vue` exposes the developer's comments and the flag:

   ```javascript
   export default {
     name: 'Duck',
     data () {
       return {
         // Did you know that comment are readable by the end user ?
         // Well, this because I build the application with the source maps enabled !!!
         // So please, disable source map when you build for production
         // Here is your flag : BecauseSourceMapsAreGreatForDebuggingButNotForProduction
         'msg': 'Quack quack !! :).'
       }
     }
   }
   ```

## Alternative Solutions

- **CLI extraction with `curl` and `jq`** (works on any `.js.map` file in seconds):
  ```text
  $ curl -s http://challenge01.root-me.org/web-client/ch27/static/js/app.a92c5074dafac0cb6365.js.map \
    | jq -r '.sourcesContent[]' | grep -i -C 2 "flag"
  // Here is your flag : BecauseSourceMapsAreGreatForDebuggingButNotForProduction
  ```
- **Dump every original source file to disk using Python**:
  ```python
  import json, os, urllib.request

  url = "http://challenge01.root-me.org/web-client/ch27/static/js/app.a92c5074dafac0cb6365.js.map"
  data = json.loads(urllib.request.urlopen(url).read())
  for src, content in zip(data["sources"], data["sourcesContent"]):
      if "Hidden" in src or "flag" in content.lower():
          print(f"=== {src} ===\n{content}")
  ```
- **Dedicated recon tools**: `shuji` or `sourcemapper` can automatically reconstruct entire frontend repositories from exposed `.js.map` files during bug bounties and pentests.

## Security Notes

- Always disable public source maps in production builds (e.g., `productionSourceMap: false` in Vue CLI or `devtool: false` / `hidden-source-map` in Webpack), or upload `.map` files privately to your error-tracking platform (Sentry, Datadog) rather than serving them on your public CDN.

## Flag

> `BecauseSourceMapsAreGreatForDebuggingButNotForProduction`
{: .prompt-tip }
