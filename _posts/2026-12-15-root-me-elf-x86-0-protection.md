---
title: "[Root-Me] Reverse - ELF x86 - 0 protection"
date: 2026-12-15 20:00:00 +0100
categories: [Reverse, Root-Me]
tags: [root-me, cracking, elf, x86, linux, reverse-engineering, strings]
image:
  path: /assets/post/root-me/icon.svg
  alt: Root-Me Logo
---

A write-up for the **ELF x86 - 0 protection** challenge from [Root-Me](https://www.root-me.org/en/Challenges/Cracking/ELF-x86-0-protection) (Reverse / Cracking category).

## ELF x86 - 0 protection

**Goal**  
This is the introductory Cracking challenge on Root-Me. We are given a 32-bit Linux executable (`ch1.bin`) written in C and compiled with GCC without any obfuscation or protection. The goal is to find the valid password accepted by the program.

**Tools used**
- `file` — identify the binary type and architecture
- `strings` — extract readable ASCII strings stored in the binary
- `objdump` / `ltrace` / `gdb` *(optional)* — inspect the `strcmp` check directly

**Solution**

1. **Inspect the binary**

   Start by checking what kind of file `ch1.bin` is:

   ```text
   $ file ch1.bin
   ch1.bin: ELF 32-bit LSB executable, Intel i386, version 1 (SYSV), dynamically linked, interpreter /lib/ld-linux.so.2, for GNU/Linux 2.6.9, not stripped
   ```

   ![file ch1.bin output](/assets/post/root-me/cracking-elf-x86-0-protection/file.png)

   It is a standard 32-bit x86 ELF executable, dynamically linked and not stripped, with no packing or protection.

2. **Extract readable strings**

   Since the challenge has no protection, hardcoded passwords stored inside the `.rodata` section often appear in plain text. Running `strings` reveals the `strcmp` reference and the password sitting right above the challenge messages:

   ```text
   $ strings ch1.bin
   ...
   strcmp
   ...
   123456789
   #####################################################################
   ##         Bienvennue dans ce challenge de cracking                ##
   #####################################################################
   Veuillez entrer le mot de passe :
   Bien joue, vous pouvez valider l'epreuve avec le pass : %s!
   Dommage, essaye encore une fois.
   ```

   ![strings ch1.bin output](/assets/post/root-me/cracking-elf-x86-0-protection/strings.png)

   Right next to the success and failure messages sits the string `123456789`.

   *(Alternatively, running the binary under `ltrace` or disassembling `main` with `objdump -d -M intel ch1.bin` confirms that the program compares your input against `"123456789"` using `strcmp()`.)*

3. **Verify the password**

   Make the binary executable and test `123456789`:

   ```text
   $ chmod +x ch1.bin
   $ ./ch1.bin
   Veuillez entrer le mot de passe : 123456789
   Bien joue, vous pouvez valider l'epreuve avec le pass : 123456789!
   ```

   ![Running ch1.bin with the correct password](/assets/post/root-me/cracking-elf-x86-0-protection/verify.png)

## Flag

> `123456789`
{: .prompt-tip }
