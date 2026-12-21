---
title: "[Root-Me] Steganography - Steganomobile"
date: 2026-12-21 10:50:00 +0100
categories: [Steganography, Root-Me]
tags: [root-me, steganography, multi-tap, sms, t9, keypad, python]
image:
  path: /assets/post/root-me/icon.svg
  alt: Root-Me Logo
---

A write-up for the **Steganomobile** challenge from [Root-Me](https://www.root-me.org/en/Challenges/Steganography/Steganomobile) (Steganography category).

## Steganomobile

**Goal**  
The challenge states: *"After extraction of mobile data, the investigator recovered this sequence of numbers. Maybe a phone number?"*

```text
222-33-555-555-7-44-666-66-33
```

Our goal is to decode this sequence into the hidden word.

**Tools used**
- Classic mobile phone keypad (Multi-tap / ABC SMS input)
- `python3` / `dCode` *(alternatives)*

**Solution**

1. **Recognize the Multi-Tap SMS encoding**

   Notice that every hyphen-separated group repeats a single digit between `2` and `9` at most 3 or 4 times (`222`, `33`, `555`, `7`, `44`, `666`, `66`, `33`). That is the exact signature of **Multi-Tap (ABC) typing** on a classic mobile phone keypad (before touchscreens / T9 predictive text):

   | Key | Letters |
   | :---: | :---: |
   | `2` | `A B C` |
   | `3` | `D E F` |
   | `4` | `G H I` |
   | `5` | `J K L` |
   | `6` | `M N O` |
   | `7` | `P Q R S` |
   | `8` | `T U V` |
   | `9` | `W X Y Z` |

2. **Decode each group**

   - `222` → 3rd letter on key `2` → **`C`**
   - `33` → 2nd letter on key `3` → **`E`**
   - `555` → 3rd letter on key `5` → **`L`**
   - `555` → 3rd letter on key `5` → **`L`**
   - `7` → 1st letter on key `7` → **`P`**
   - `44` → 2nd letter on key `4` → **`H`**
   - `666` → 3rd letter on key `6` → **`O`**
   - `66` → 2nd letter on key `6` → **`N`**
   - `33` → 2nd letter on key `3` → **`E`**

   Combining the letters gives `CELLPHONE`. Submitting it in **lowercase** (`cellphone`) validates the challenge.

## Alternative Solutions

- **Python decoder script**:
  ```python
  KEYPAD = {
      "2": "abc", "3": "def", "4": "ghi", "5": "jkl",
      "6": "mno", "7": "pqrs", "8": "tuv", "9": "wxyz",
  }

  seq = "222-33-555-555-7-44-666-66-33"
  word = "".join(KEYPAD[g[0]][len(g) - 1] for g in seq.split("-"))
  print(word)
  # cellphone
  ```
- **dCode Multi-Tap Phone**: Paste `222-33-555-555-7-44-666-66-33` into [dCode's Multi-Tap Phone (SMS) decoder](https://www.dcode.fr/multitap-abc-cipher) to decode automatically, then convert to lowercase.

## Key Takeaways

- Groups of identical repeated digits restricted to `2–9` (lengths 1–3, or 1–4 for `7` and `9`) almost always indicate **Multi-Tap SMS keypad encoding**.
- If an uppercase CTF flag is rejected, always test lowercase as well.

## Flag

> `cellphone`
{: .prompt-tip }
