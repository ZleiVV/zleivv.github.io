---
title: "[TryHackMe] OSINT - Geolocating Images"
date: 2026-12-21 15:05:00 +0100
categories: [OSINT, TryHackMe]
tags: [tryhackme, osint, imint, geolocation, yandex, google-maps, reverse-image-search]
image:
  path: /assets/post/thm/icon.png
  alt: TryHackMe Logo
---

A write-up for the **Geolocating Images** OSINT / IMINT room from [TryHackMe](https://tryhackme.com/room/geolocatingimages) (OSINT category).

## Geolocating Images

**Goal**  
This room teaches practical **IMINT (Imagery Intelligence)** and **geolocation** methodology across four progressively harder images — moving from automated reverse image search to pure visual landmark deduction on maps and Street View.

**Tools used**
- [Yandex Images](https://yandex.com/images/) (and Bing Visual Search / Google Lens) — reverse image search
- [Google Maps](https://maps.google.com/) & Street View — landmark verification and camera angle triangulation
- `exiftool` — check for embedded EXIF metadata first

---

## Solution

### Image 1 — Reverse Image Search (`China`)

1. The first exercise compares **Yandex Reverse Image Search** against Google Images. While Google tends to look for near-exact duplicates or broad generic categories, Yandex excels at matching landmarks, skylines, and architectural features from different angles.
2. Uploading `image1` to Yandex Images quickly identifies the site's location in **China**.

### Image 2 — Visual Landmarks Without Reverse Search (`Wrigleyville Sports`)

1. This exercise asks us to geolocate a public webcam image purely from visual context and identify the specific building/store where the camera is placed.
2. The visible stadium marquee and street layout point straight to **Wrigley Field** in Chicago, Illinois (N Clark St & W Addison St).
3. Matching the camera's perspective and elevation in **Google Street View** right across the intersection points directly to the shop opposite the stadium entrance: **Wrigleyville Sports**.

### Image 3 — Environmental & Architectural Clues (`Meudon Observatory`)

1. Analyzing the skyline, French surroundings near Paris, and the distinctive astronomical observatory complex narrows the view down to Meudon, southwest of Paris.
2. As hinted by the room, the unique Google Maps identifier that returns this exact spot is **Meudon Observatory**.

### Image 4 — Iconic Landmark Recognition (`Abbey Road`)

1. The white zig-zag road markings (characteristic of UK pedestrian crossings), Belisha beacons, leafy residential surroundings, and famous zebra crossing point immediately to **Abbey Road** in London.
2. Verifying via Google Street View (Abbey Road & Grove End Road, London NW8) confirms the exact crosswalk and surrounding buildings.

---

## Alternative Methodology & OSINT Checklist

When geolocating an unknown image in OSINT CTFs:
1. **Check metadata first**: Run `exiftool -a image.jpg` for GPS coordinates, camera model, or timezone hints.
2. **Crop strategically**: Crop around a single storefront sign, crest, or distinctive roofline before submitting to Yandex Images, Bing Visual Search, or Google Lens.
3. **Analyze passive clues**: Driving side, license plates, road markings, street furniture, shop signage, language/scripts, and vegetation.
4. **Verify via Street View & SunCalc**: Always confirm the exact camera angle and nearby landmarks on Google Maps / OpenStreetMap.

## Flags / Answers

> - **Image 1:** `China`
> - **Image 2:** `Wrigleyville Sports`
> - **Image 3:** `Meudon Observatory`
> - **Image 4:** `Abbey Road`
{: .prompt-tip }
