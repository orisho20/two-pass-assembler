# Two-Pass Assembler in C

A complete assembler for a 24-bit imaginary machine, written in ANSI C (C90).
Built as the final project of the Open University of Israel course *20465 – Systems Programming Laboratory*.

> **Source code is available on request.** The course's academic integrity policy forbids publishing
> the solution openly, so the code lives in a private repository. This page describes the design,
> the verification work and real input/output.

## What it does

It translates assembly source files (`.as`) into machine code, producing:

| Output | Content |
|--------|---------|
| `.am`  | the source after macro expansion |
| `.ob`  | the machine-code image: code words from address 100, then the data words, in hex |
| `.ent` | entry symbols and their addresses (only if the file declares entries) |
| `.ext` | every address that refers to an external symbol (only if there are such references) |

The machine: 24-bit words, 2²¹ memory cells, 8 registers, 16 operations, 4 addressing modes
(immediate, direct, relative, register), and an A/R/E relocation field in every instruction word.

## Architecture

```mermaid
flowchart LR
    A[prog.as] --> B[Pre-assembler<br/>macro expansion]
    B -->|prog.am| C[First pass<br/>syntax checks, symbol table,<br/>encode label-independent words]
    C --> D[Second pass<br/>resolve labels,<br/>entries and externals]
    D --> E[prog.ob / .ent / .ext]
```

- **10 modules** (~2,550 lines including documentation): pre-assembler, first pass, second pass,
  symbol table, macro table, memory image, operation table, assembler context, utilities, driver.
- **No global state.** Each source file gets its own context struct that owns every table and
  buffer, so files never affect each other and cleanup is a single call.
- **Hash tables with chaining** for symbols and macros; **growable arrays** (capacity doubling)
  for the code and data images.
- **Fail-safe memory handling.** Allocation failure reports the error, releases everything,
  removes partial output files and exits — checked by failing each allocation in turn on sample programs.
- **Every error is reported.** The assembler does not stop at the first error: each erroneous
  line is reported, and a file with errors leaves no output files.
- Builds with `gcc -ansi -Wall -pedantic` (and `-Wextra`) with **zero warnings**.

## Verification

Correctness was treated as something to measure, not assume:

- **Golden test** – the worked example from the course booklet produces the published result:
  every address and machine word, entry and external reference.
- **Regression suite** – 116 cases covering directives, operations, addressing modes, error handling
  and boundary values (21-bit immediates, 24-bit data, the 2²¹-cell memory limit), run with
  `make test` against reviewed expected results.
- **Differential fuzzing** – over 100,000 generated programs (valid, mutated and macro-heavy) during
  development, compared with an independent Python reference implementation: accept/reject and
  output files byte for byte. About 9,000 of them were also checked for the exact set of
  reported error lines.
- **Mutation testing** of the test harness – every deliberately planted bug was caught.
- **Memory safety** – AddressSanitizer, UndefinedBehaviorSanitizer and Valgrind: no leaks
  or invalid accesses found.

## Examples

[`examples/valid/`](examples/valid) – programs with the files the assembler generated for them
(excerpt of `macros.as` and its output):

```asm
mcro swap
        mov     r1, r3
        mov     r2, r1
        mov     r3, r2
mcroend
        .entry  START
        .extern PRINT
START:  cmp     r1, r2
        bne     &DONE
        swap
        jsr     PRINT
DONE:   prn     COUNT
```

```text
macros.ob                macros.ent          macros.ext
     19 11               START 0000104       PRINT 0000113
0000100 011904           MSG 0000123         PRINT 0000117
0000101 0003ba
...
```

[`examples/errors/`](examples/errors) – faulty programs for each stage, with the assembler's
messages (`*.txt`):

```text
Error in 'firstpass.am' at line 1: Invalid symbol name: first character must be alphabetic
Error in 'firstpass.am' at line 3: Symbol name too long
Error in 'firstpass.am' at line 6: No instruction/directive after symbol
...
```

## Development notes

I wrote the original implementation as the course's final project. I then used an AI assistant to
improve it: it contributed fixes, the test suite and the fuzzing described under *Verification*.

## Tech

C90 · GCC · Make · Linux · Python (test and fuzzing tooling)
