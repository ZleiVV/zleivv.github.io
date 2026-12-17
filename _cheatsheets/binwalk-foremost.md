---
title: Binwalk / Foremost
domain: Forensic & Stego
icon: fas fa-file-archive
description: Scanning images, binaries, and firmware dumps for embedded files and carving payloads.
order: 11
---

[← Back to Cheatsheets](/cheatsheets/)

## Scan for Embedded File Signatures (Binwalk)

Detect ZIP archives, PNGs, ELF headers, or filesystems appended inside another file:

```text
$ binwalk image.png
DECIMAL       HEXADECIMAL     DESCRIPTION
--------------------------------------------------------------------------------
0             0x0             PNG image, 800 x 600, 8-bit/color RGBA
148290        0x24342         Zip archive data, at least v2.0 to extract, name: secret.txt
```

## Automatically Extract Embedded Files

Extract everything Binwalk detects into `_<filename>.extracted/`:

```text
$ binwalk -e image.png
$ ls _image.png.extracted/
24342.zip  secret.txt
```

## Recursive Extraction (Matryoshka Mode)

Keep extracting nested archives automatically (`-M`):

```text
$ binwalk -eM firmware.bin
```

## Carve Files by Header/Footer (Foremost)

Useful for disk images or corrupted files where Binwalk misses fragments:

```text
$ foremost -i disk.img -o ./carved_output
$ ls ./carved_output
audit.txt  jpg/  pdf/  png/  zip/
```

## Inspect Magic Bytes (`xxd`)

Check the first 64 bytes of an unknown or corrupted file (e.g., broken PNG header `89 50 4E 47`):

```text
$ xxd -l 64 suspicious_file
00000000: 8950 4e47 0d0a 1a0a 0000 000d 4948 4452  .PNG........IHDR
00000010: 0000 0320 0000 0258 0806 0000 009a 7c1c  ... ...X......|.
```

## Slice Bytes at a Specific Offset (`dd`)

Manually carve out bytes starting from a hex offset found with Binwalk:

```text
$ dd if=image.png of=hidden.zip bs=1 skip=148290
1024+0 records in
1024+0 records out
```
