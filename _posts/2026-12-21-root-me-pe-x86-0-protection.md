---
title: "[Root-Me] Reverse - PE x86 - 0 protection"
date: 2026-12-21 10:00:00 +0100
categories: [Reverse, Root-Me]
tags: [root-me, cracking, pe, x86, windows, reverse-engineering, objdump, radare2, ghidra]
image:
  path: /assets/post/root-me/icon.svg
  alt: Root-Me Logo
---

A write-up for the **PE x86 - 0 protection** challenge from [Root-Me](https://www.root-me.org/en/Challenges/Cracking/PE-x86-0-protection) (Reverse / Cracking category, originally from GreHack CTF 2012).

## PE x86 - 0 protection

**Goal**  
We are given an unprotected 32-bit Windows executable (`ch15.exe`). Unlike the previous ELF challenges where the password was stored as a single contiguous ASCII string in `.rodata`, running `strings` alone will not immediately reveal the flag. Our objective is to analyze the binary's validation routine and recover the expected password.

**Tools used**
- `file` — identify the PE32 executable format
- `objdump` — inspect `.rdata` strings and disassemble `.text` in Intel syntax
- `radare2` / `Ghidra` / `x32dbg` *(alternatives)* — static decompilation or dynamic debugging
- `wine` *(optional on Linux)* — run the Windows executable locally to verify the password

**Solution**

1. **Identify the binary**

   Start by checking the architecture and format of `ch15.exe`:

   ```text
   $ file ch15.exe
   ch15.exe: PE32 executable (console) Intel 80386 (stripped to external PDB), for MS Windows, 7 sections
   ```

   This is a 32-bit Windows Portable Executable (PE32) console application with no packer or anti-debug protections.

2. **Inspect readable strings**

   Running `strings` (or inspecting `.rdata` with `objdump -s -j .rdata ch15.exe`) reveals how the binary expects to be invoked and its success/failure messages:

   ```text
   $ strings ch15.exe | grep -E "Usage|Gratz|Wrong"
   Usage: %s pass
   Gratz man :)
   Wrong password
   ```

   Notice that the password itself does not appear as a contiguous string. That is a classic indicator that the binary either computes the password dynamically or compares characters individually against immediate byte values.

3. **Disassemble and locate the validation function**

   Disassemble the binary with `objdump` (or open it in `radare2` with `r2 -A ch15.exe`) and search for cross-references to `"Gratz man :)"` or `"Wrong password"`:

   ```text
   $ objdump -d -M intel ch15.exe | grep -B 30 -A 5 "404054"
   ```

   In `main`, the program checks that at least one command-line argument was supplied (`argc > 1`), computes its length with `strlen`, and calls the verification helper function (around `0x00401726`). Inside that function, the password is checked **character by character** after verifying that the length equals `7`:

   ```text
   cmp    DWORD PTR [ebp+0xc], 0x7   ; strlen(pass) == 7 ?
   jne    wrong_password
   mov    eax, DWORD PTR [ebp+0x8]
   cmp    BYTE PTR [eax], 0x53       ; 'S'
   jne    wrong_password
   cmp    BYTE PTR [eax+0x1], 0x50   ; 'P'
   jne    wrong_password
   cmp    BYTE PTR [eax+0x2], 0x61   ; 'a'
   jne    wrong_password
   cmp    BYTE PTR [eax+0x3], 0x43   ; 'C'
   jne    wrong_password
   cmp    BYTE PTR [eax+0x4], 0x49   ; 'I'
   jne    wrong_password
   cmp    BYTE PTR [eax+0x5], 0x6f   ; 'o'
   jne    wrong_password
   cmp    BYTE PTR [eax+0x6], 0x53   ; 'S'
   jne    wrong_password
   ```

   Converting each hex byte to ASCII yields the 7-character password:

   | Offset | Hex | ASCII |
   | :---: | :---: | :---: |
   | `0` | `0x53` | `S` |
   | `1` | `0x50` | `P` |
   | `2` | `0x61` | `a` |
   | `3` | `0x43` | `C` |
   | `4` | `0x49` | `I` |
   | `5` | `0x6f` | `o` |
   | `6` | `0x53` | `S` |

4. **Verify the password**

   Using `wine` on Linux (or running directly on Windows):

   ```text
   $ wine ./ch15.exe SPaCIoS 2>/dev/null
   Gratz man :)
   ```

## Alternative Solutions

- **Decompiling with Ghidra or Binary Ninja**: Importing `ch15.exe` into Ghidra and jumping to the string `"Gratz man :)"` via *Search → For Strings* immediately leads to the decompiled C code showing `if (len == 7 && arg[0] == 'S' && arg[1] == 'P' && ...)` — no manual hex-to-ASCII conversion needed.
- **Radare2 one-liner**: Analyze the binary and inspect cross-references to the success string directly from the terminal:
  ```text
  $ r2 -q -c "aaa; axt @ str.Gratz_man_:_; pdf @ main" ch15.exe
  ```
- **Automated byte extraction with Python**: If you already dumped the `cmp BYTE PTR` lines from `objdump`, you can convert the hex values directly:
  ```python
  bytes([0x53, 0x50, 0x61, 0x43, 0x49, 0x6f, 0x53]).decode()
  # 'SPaCIoS'
  ```

## Key Takeaways

- Hardcoding a secret character-by-character hides it from `strings`, but leaves the exact comparison bytes plainly visible in the disassembly and decompiler output.
- On Linux, `objdump`, `radare2`, `Ghidra`, and `wine` let you reverse and test Windows PE binaries without needing a Windows VM.

## Flag

> `SPaCIoS`
{: .prompt-tip }
