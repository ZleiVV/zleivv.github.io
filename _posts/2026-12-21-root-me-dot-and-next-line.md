---
title: "[Root-Me] Steganography - Dot and next line"
date: 2026-12-21 10:45:00 +0100
categories: [Steganography, Root-Me]
tags: [root-me, steganography, text-steganography, visual-analysis, python]
image:
  path: /assets/post/root-me/icon.svg
  alt: Root-Me Logo
---

A write-up for the **Dot and next line** (*Point à la ligne*) challenge from [Root-Me](https://www.root-me.org/en/Challenges/Steganography/Dot-and-next-line) (Steganography category).

## Dot and next line

**Goal**  
The challenge provides an archive (`ch5.zip`) containing an image of a French text passage (paired with the Jean de La Fontaine quote *"Rien de trop est un point dont on parle sans cesse et qu'on n'observe point."*). Looking closely at the text, punctuation dots (`.`) appear in completely abnormal places mid-sentence, and line breaks occur at irregular widths.

Our objective is to understand the visual steganography rule hinted by the title **"Dot and next line"** (*Point à la ligne*) and extract the hidden meeting message.

**Tools used**
- Visual inspection (aligned monospace view)
- `python3` *(alternative — automating character extraction from coordinates)*

**Solution**

1. **Analyze the title and text layout**

   The French title *Point à la ligne* (literally "full stop, new line" / "dot and next line") is a pun pointing directly to the steganographic technique:
   - Every **dot (`.`)** in the text acts as a **pointer** to a specific character in the adjacent line right above/below it!

2. **Test the two directional hypotheses**

   For every misplaced period `.` in the image, look vertically at the exact column position:
   - **Character directly below each dot**: produces gibberish (`urpa de...`).
   - **Character directly above each dot** (reading top-to-bottom across the paragraph): cleanly spells out a coherent French rendezvous message!

   ```text
   c - h - a - t - e - l - e - t - 1 - 5 - h
   ```

   **`chatelet15h`** — a clear reference to meeting at *Châtelet* (the central Paris metro hub) at *15h* (3:00 PM).

## Alternative Solutions

- **Automating extraction on fixed-width text**: Whenever you encounter a similar dot-pointer steganography challenge in a plain `.txt` file (instead of an image), you can test both directions (`row - 1` and `row + 1`) instantly in Python:
  ```python
  lines = open("text.txt").read().splitlines()

  above, below = [], []
  for r, line in enumerate(lines):
      for c, ch in enumerate(line):
          if ch == ".":
              if r > 0 and c < len(lines[r - 1]):
                  above.append(lines[r - 1][c])
              if r + 1 < len(lines) and c < len(lines[r + 1]):
                  below.append(lines[r + 1][c])

  print("Above dots:", "".join(above))
  print("Below dots:", "".join(below))
  ```
- **Grid overlay in an image editor (GIMP / Photopea)**: Draw vertical guide lines through every dot `.` in the image to guarantee you pick the exact character column above each dot without misreading proportional spacing.

## Key Takeaways

- Not every steganography challenge hides data in binary chunks or LSB pixel planes — **linguistic and typographic steganography** (misplaced punctuation, trailing spaces, irregular kerning, acrostics) relies on visual anomalies.
- Always pay close attention to challenge titles and quotes; here, *"Point à la ligne"* and La Fontaine's quote about *"un point ... qu'on n'observe point"* point straight at the periods.

## Flag

> `chatelet15h`
{: .prompt-tip }
