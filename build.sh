#!/bin/sh
# build.sh [pdf|gray]: builds the book into build/.
#
#   pdf   build/book.pdf (xelatex, with latexmk); the default
#   gray  build/book-gray.pdf, the same with all colors turned into gray,
#         to see how the book prints in black and white
#
# The example programs are included directly from examples/chNN/*.jov, and
# the values shown after an example from examples/chNN/*.expect.  The build
# does not run them; README.md describes how they are checked.
set -e
cd "$(dirname "$0")"
what=${1:-pdf}
# The version is the text of VERSION; the date is the day of the build.
version=$(cat VERSION 2>/dev/null || echo "Draft")
date=$(LC_ALL=C date '+%-d %B %Y')
mkdir -p build
printf '\\newcommand{\\bookversion}{%s}\n\\newcommand{\\bookdate}{%s}\n' \
  "$version" "$date" > build/version.tex
if [ "$what" = pdf ]; then
  latexmk -xelatex -outdir=build -interaction=nonstopmode -halt-on-error -quiet book.tex
  echo "build/book.pdf"
elif [ "$what" = gray ]; then
  latexmk -xelatex -outdir=build -jobname=book-gray -interaction=nonstopmode -halt-on-error -quiet \
    -usepretex='\PassOptionsToPackage{gray}{xcolor}' book.tex
  echo "build/book-gray.pdf"
else
  echo "usage: build.sh [pdf|gray]" >&2
  exit 2
fi
