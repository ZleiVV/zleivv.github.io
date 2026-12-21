---
title: "[Root-Me] Steganography - EXIF - Metadata"
date: 2026-12-21 10:40:00 +0100
categories: [Steganography, Root-Me]
tags: [root-me, steganography, exif, metadata, exiftool, gps, osint, png]
image:
  path: /assets/post/root-me/icon.svg
  alt: Root-Me Logo
---

A write-up for the **EXIF - Metadata** challenge from [Root-Me](https://www.root-me.org/en/Challenges/Steganography/EXIF-Metadata) (Steganography category).

## EXIF - Metadata

**Goal**  
The challenge gives us a small PNG image (`ch1.png` depicting Pepo the frog) with the statement: *"Our sad friend pepo got lost! Can you find where he is? The password is the city where pepo is located."*

Our goal is to inspect the image's **EXIF metadata**, extract any embedded GPS coordinates, and reverse-geocode them to find the city.

**Tools used**
- `exiftool` — extract EXIF, PNG chunks, and GPS coordinates
- OpenStreetMap / Google Maps / `geopy` — convert GPS coordinates into a city name

**Solution**

1. **Extract all metadata with `exiftool`**

   Run `exiftool` (with `-a` to allow duplicate tags) on `ch1.png`:

   ```text
   $ exiftool -a ch1.png
   File Type                       : PNG
   Image Width                     : 96
   Image Height                    : 96
   Image Description               : S0rry_N0_Gu3ss1ng_Gh1zm0!
   Owner Name                      : ISISTM
   GPS Latitude Ref                : North
   GPS Latitude                    : 43 deg 17' 56.27" N
   GPS Longitude Ref               : East
   GPS Longitude                   : 5 deg 22' 49.38" E
   GPS Position                    : 43 deg 17' 56.27" N, 5 deg 22' 49.38" E
   ```

   *(Note: Modern PNG supports an `eXIf` chunk, which is why `exiftool` extracts GPS tags cleanly even though EXIF is historically associated with JPEGs. Watch out for the decoy `Image Description: S0rry_N0_Gu3ss1ng_Gh1zm0!` — the prompt explicitly asks for the city!)*

2. **Convert coordinates to decimal degrees**

   You can ask `exiftool` to output decimal GPS coordinates directly (`-n` disables print conversion):

   ```text
   $ exiftool -n -p '$GPSLatitude, $GPSLongitude' ch1.png
   43.2989640793278, 5.38038253781111
   ```

3. **Reverse-geocode the coordinates**

   Searching `43.298964, 5.380383` on Google Maps or OpenStreetMap points directly to **Place des Capucines, 13001 Marseille, France**.

## Alternative Solutions

- **Automate reverse geocoding in Python (`geopy` / Nominatim)**:
  ```python
  from geopy.geocoders import Nominatim

  geolocator = Nominatim(user_agent="rootme-exif")
  location = geolocator.reverse("43.298964, 5.380383")
  print(location.raw["address"]["city"])
  # Marseille
  ```
- **Using `curl` with OpenStreetMap Nominatim API**:
  ```text
  $ curl -s -A "ctf-writeup" "https://nominatim.openstreetmap.org/reverse?format=json&lat=43.298964&lon=5.380383" | jq -r '.address.city'
  Marseille
  ```
- **Checking raw PNG chunks with `strings` or `pngcheck`**: Even without `exiftool`, `pngcheck -v ch1.png` reveals the presence of an `eXIf` chunk, and online tools like [Metadata2Go](https://www.metadata2go.com/) display the same GPS fields in a browser.

## Key Takeaways

- Always check metadata (`exiftool`) as Step 1 on any image, PDF, or media file in Steganography and OSINT challenges.
- Remember that **PNG files can also carry EXIF data** inside the `eXIf` chunk — never assume only `.jpg` files hold GPS tags.

## Flag

> `Marseille`
{: .prompt-tip }
