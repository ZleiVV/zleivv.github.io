---
title: "[Root-Me] Reverse - ELF x86 - Basic"
date: 2026-12-17 11:45:00 +0100
categories: [Reverse, Root-Me]
tags: [root-me, cracking, elf, x86, linux, reverse-engineering, strings, gdb]
image:
  path: /assets/post/root-me/icon.svg
  alt: Root-Me Logo
---

A write-up for the **ELF x86 - Basic** challenge from [Root-Me](https://www.root-me.org/en/Challenges/Cracking/ELF-x86-Basic) (Reverse / Cracking category).

## ELF x86 - Basic

**Goal**  
This is the second introductory Cracking challenge on Root-Me. We are given a 32-bit Linux executable (`ch2.bin`) that asks for both a **username** and a **password**. Once both credentials match, the binary prints the validation password (flag).

**Tools used**
- `file` — identify the binary type and architecture
- `strings` — extract readable strings from the binary
- `objdump` / `gdb` *(optional)* — inspect the two `strcmp` comparisons or bypass them dynamically

**Solution**

1. **Inspect the binary**

   Start by checking the file format and architecture of `ch2.bin`:

   ```text
   $ file ch2.bin
   ch2.bin: ELF 32-bit LSB executable, Intel i386, version 1 (SYSV), statically linked, for GNU/Linux 2.6.9, not stripped
   ```

   It is a 32-bit x86 ELF executable, statically linked and not stripped. Because it is statically linked, `strings` will output many libc strings as well, so filtering around the challenge text helps.

2. **Extract the hardcoded credentials**

   Run `strings` and search around the prompt/success messages (for example with `grep -C 5 "Bien joue"` or `grep -C 5 "username"`):

   ```text
   $ strings ch2.bin | grep -C 5 "Bien joue"
   ...
   John
   the ripper
   Bien joue, vous pouvez valider l'epreuve avec le mot de passe : 987654321 !
   ...
   ```

   We can spot both expected inputs right away:
   - **Username:** `John`
   - **Password:** `the ripper`

   *(Alternatively, disassembling `main` with `gdb` or `objdump -d -M intel ch2.bin` shows two sequential `strcmp()` calls comparing the user inputs against `"John"` and `"the ripper"`, or you can bypass both checks at runtime in GDB by setting `$eax = 0` right after each `strcmp`.)*

3. **Verify the credentials**

   Make the binary executable and enter `John` followed by `the ripper`:

   ```text
   $ chmod +x ch2.bin
   $ ./ch2.bin
   username: John
   password: the ripper
   Bien joue, vous pouvez valider l'epreuve avec le mot de passe : 987654321 !
   ```

<!-- TODO: Replace with your screenshot(s) once uploaded to assets/post/root-me/reverse-elf-x86-basic/
![ELF x86 - Basic solution](/assets/post/root-me/reverse-elf-x86-basic/screenshot.png)
-->

## Flag

> `987654321`
{: .prompt-tip }
