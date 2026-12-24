# JOVIAL (J73) in Modern Terms

A short introduction to JOVIAL (J73), the language of MIL-STD-1589C,
that explains its concepts in the terminology programmers use today.
See [outline.md](outline.md) for the outline, the terminology and the
decisions.

## Layout

| Path | Content |
|---|---|
| `book.tex`, `preamble.tex` | the main file and the macros (colors and listing style for J73, the boxes, `\example`, `\term`, `\st`, `\std`) |
| `pagebreaks.tex` | the page breaks around listings, headings and boxes |
| `chapters/` | one file per chapter |
| `examples/chNN/` | the example programs; `NAME.jov` is the program, `NAME.expect` the values its variables hold at the end (if the example computes any) |
| `VERSION` | the version printed on the title page |

## Building

On Linux or in WSL (xelatex, latexmk and the DejaVu fonts must be installed):

```sh
./build.sh          # build/book.pdf
./build.sh gray     # build/book-gray.pdf, all colors turned into gray
```
