---
title: ExifTool / Steghide / zsteg
domain: Forensic & Stego
icon: fas fa-eye-slash
description: Metadata inspection and image/audio steganography extraction tools.
order: 12
---

[← Back to Cheatsheets](/cheatsheets/)

## Read File Metadata & GPS Coordinates (ExifTool)

Check comments, author fields, PNG `eXIf` chunks, and extract decimal GPS coordinates directly (`-n`):

```text
$ exiftool -a ch1.png
Image Description               : ...
GPS Position                    : 43 deg 17' 56.27" N, 5 deg 22' 49.38" E

$ exiftool -n -p '$GPSLatitude, $GPSLongitude' ch1.png
43.2989640793278, 5.38038253781111
```

## Inspect Hidden Data Info (Steghide)

Check if a JPEG, BMP, WAV, or AU file contains an embedded Steghide payload:

```text
$ steghide info photo.jpg
"photo.jpg":
  format: jpeg
  capacity: 12.4 KB
Try to get information about embedded data ? (y/n) y
Enter passphrase:
  embedded file "secret.txt":
    size: 28.0 Byte
```

## Extract Embedded Payload (Steghide)

Extract with a known passphrase (use `-p ""` to try an empty passphrase):

```text
$ steghide extract -sf photo.jpg -p ""
wrote extracted data to "secret.txt".
```

## Analyze PNG / BMP LSB Channels (zsteg)

Scan all bit planes and RGB/alpha channels for hidden ASCII text or files:

```text
$ zsteg -a image.png
b1,rgb,lsb,xy       .. text: "FLAG{lsb_stego_found}"
b1,bgr,lsb,xy       .. file: data
```

## Extract a Specific zsteg Channel

Dump the exact payload found in a specific channel:

```text
$ zsteg -E "b1,rgb,lsb,xy" image.png > extracted.bin
```

## Validate PNG Chunks & CRC (pngcheck)

Detect tampered image dimensions, trailing data after `IEND`, or hidden chunks:

```text
$ pngcheck -v image.png
  chunk IHDR at offset 0x0000c, length 13
  chunk tEXt at offset 0x00025, length 26
  chunk IEND at offset 0x08420, length 0
  OK: image.png (800x600, 32-bit RGB+alpha)
```
