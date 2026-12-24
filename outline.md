# JOVIAL (J73) in Modern Terms: outline

Outline for a short introduction to JOVIAL (J73) as defined by
MIL-STD-1589C (6 July 1984). The book explains the language in the
terminology programmers use today. The terms of the standard are given
once, where a concept is introduced, so that a reader can still read the
standard and the older literature; after that the modern term is used.

## Conventions

- Nothing is stated about the language that MIL-STD-1589C does not
  support. Results that depend on the implementation are stated in terms
  of the implementation parameters of 1589C 1.4; a concrete number is
  given only as an explicit condition ("if BITSINWORD is 16, ...").
  "Machine note" boxes say what depends on the implementation;
  "Pitfall" boxes describe traps that a compiler does not report.
- Programs are written as in MIL-STD-1589C: reserved words and names in
  upper case. In the typeset text reserved words are printed in bold.
- There is no J73 implementation that a reader can run today. The book
  therefore never shows program output. An example is a complete program
  or a fragment of one; where it computes something, the values its
  variables hold at the end are shown after it ("At the end:"), taken from
  `examples/chNN/NAME.expect`.
- Every example and every stated result is checked by hand against
  MIL-STD-1589C, with a reference to the section that decides it. The
  examples are kept as separate files so that they can be checked
  mechanically as soon as a J73 front end exists (see Decisions).
- References to the standard are written "1589C 2.1.1.3".

## Chapters

| # | Chapter | Pages |
|---|---|---|
| – | Preface, contents | 6 |
| 1 | Introduction: where J73 comes from, what kind of language it is, a language without input and output, what depends on the machine, a first program, conventions | 4 |
| 2 | Program structure and lexical elements: modules, `START`/`TERM`, the main program, names, reserved words, comments, blanks and lines, scope | 6 |
| 3 | Scalar types: integers (`S`, `U`) with sizes in bits, floating point (`F`), fixed point (`A`), bit strings and Booleans (`B`), character strings (`C`), status types (`STATUS`), pointers (`P`); literals; rounding attributes; type declarations; constants; implementation parameters | 12 |
| 4 | Declarations and storage: `ITEM`, presets, `STATIC` and automatic storage, `CONSTANT`, `TYPE`, declaration before use | 10 |
| 5 | Expressions: operators and precedence, integer division, result types, fixed-point arithmetic, relational and logical operators, compile-time expressions | 14 |
| 6 | Conversions and built-in functions: implicit and explicit conversion, `REP`, `BIT`, `BYTE`, `SHIFTL`, `SHIFTR`, `ABS`, `SGN`, `BITSIZE`, `FIRST`, `LAST`, `NEXT` | 12 |
| 7 | Tables: dimensions and bounds, entries, serial and parallel layout, packing, tight tables, specified tables (`POS`), `LIKE`, blocks, overlays | 18 |
| 8 | Pointers and based data: typed and untyped pointers, `@`, `LOC`, `NEXT` on pointers | 8 |
| 9 | Statements: assignment, `IF`, `CASE` and `FALLTHRU`, loops and loop variables, `EXIT`, `GOTO`, `RETURN`, `STOP`, `ABORT` | 10 |
| 10 | Procedures and functions: parameter passing, `REC` and `RENT`, abort labels as parameters, `INLINE`, machine-specific subroutines | 12 |
| 11 | Modules and compools: separate compilation, `DEF` and `REF`, the `!COMPOOL` directive, scope of external names | 8 |
| 12 | Macros and directives: `DEFINE` with parameters, `!COPY`, `!SKIP`, `!LINKAGE`, `!ORDER`, `!LEFTRIGHT`, `!REARRANGE` and the others | 12 |
| 13 | A larger example: a telemetry frame with specified tables, a fixed-point filter and a state machine with status types | 8 |
| A | Quick reference: implementation parameters and built-in functions | 8 |
| B | Glossary: terms of MIL-STD-1589C and their modern equivalents | 4 |
| C | MIL-STD-1589A, 1589B and 1589C: what differs, for readers of the older literature | 4 |
| – | Bibliography, index | 8 |

## Terminology

| MIL-STD-1589C | Term in the book | Remarks |
|---|---|---|
| complete program | program | all modules, bound together |
| module | compilation unit, module | |
| main program module | main module | contains the program body |
| procedure module | library module | subroutines only |
| compool module, compool | shared-declaration module, interface module | like a header file or a package specification, but checked |
| compool directive | import | `!COMPOOL` |
| DEF / REF specification | export / extern declaration | external linkage |
| item | scalar variable | |
| table | array of records; a single record if not dimensioned | |
| entry | element (record) of a table | |
| table item | field | |
| block | contiguous group of data | like a Fortran COMMON block |
| type class | kind of type | integer, floating, fixed, bit, character, status, pointer, table |
| attribute | type parameter | size, precision, scale, fraction |
| integer type (`S`, `U`) | signed / unsigned integer with a size in bits | |
| floating type (`F`) | floating-point type | precision = mantissa bits |
| fixed type (`A`) | fixed-point type, Q format | scale = integer bits, fraction = fraction bits |
| bit type (`B`) | bit string, bit vector | `B 1` is the Boolean type |
| character type (`C`) | fixed-length character string | padded with blanks |
| status type | enumeration type | |
| status constant `V(...)` | enumerator | |
| pointer type (`P`) | pointer; typed or untyped | untyped is like `void *` |
| round-or-truncate attribute | rounding mode | `R`, `T` (floor), `Z` (toward zero) |
| implementation parameter | target constant, implementation limit | like `<limits.h>` |
| formula | expression | |
| compile-time formula | constant expression | |
| item preset, table preset | initializer | |
| allocation permanence | storage duration | static or automatic |
| automatic allocation | stack allocation | |
| constant item | named constant | |
| type declaration | type alias | structural, not nominal |
| conversion | cast, conversion | `(* S 15 *)(X)` |
| REP conversion | the raw bits of an object | like `bit_cast` |
| statement name | label | |
| control item, control letter | loop variable | |
| subroutine | procedure or function | |
| formal / actual parameter | parameter / argument | |
| input / output parameter | in / out (or in-out) parameter | |
| REC / RENT | recursive / reentrant | |
| abort statement | non-local exit to a handler label | |
| ordinary table | array of records with compiler-chosen layout | |
| serial / parallel structure | array of structs / struct of arrays | |
| tight structure, packing | bit-packed records, struct packing | |
| specified table | record with explicit bit layout | like C bit fields or `repr(C)` with offsets |
| overlay declaration | storage aliasing | like a C `union` or Fortran `EQUIVALENCE` |
| like-option | record inclusion | |
| define, define call | macro, macro call | |
| directive | compiler directive, pragma | |
| machine-specific subroutine | intrinsic provided by the implementation | |

## Decisions

- The subject is J73 as defined by MIL-STD-1589C. MIL-STD-1589C decides
  every question. Earlier versions (1589A, 1589B) are mentioned only where
  a reader of the older literature would otherwise be misled; Appendix C
  collects these differences.
- Model for scope and order: the *Computer Programming Manual for the
  JOVIAL (J73) Language* (RADC-TR-81-143, 1981). No text is taken from it
  or from the standard, apart from short marked quotations.
- Examples: `examples/chNN/NAME.jov`, included with `\example{chNN/NAME}`.
  If an example computes values, `NAME.expect` lists the values its
  variables hold at the end, one per line (`NAME = value`). These files
  are the interface to a later mechanical check: a J73 front end runs each
  example and compares the values. Until then they are checked by hand.
- No reference machine and no assumed parameter values. A `.expect` file
  lists only values that the standard determines completely; values that
  depend on implementation parameters are explained in the text instead.
- Input and output: J73 has none, and the book does not invent any. The
  chapter on procedures explains machine-specific subroutines and how
  real programs reached their devices.
- Title page: version from `VERSION`, date of the build, license CC0 1.0.
