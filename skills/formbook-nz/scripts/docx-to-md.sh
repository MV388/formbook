#!/bin/sh
# docx-to-md.sh <draft.docx> <work-dir>
# Turn the lawyer's Word draft into text the agent can restructure: <work-dir>/source.md (GitHub-flavoured
# markdown, Word footnotes kept as [^n]) and <work-dir>/source.txt (plain text, the reference for content-diff.sh).
# Refuses a draft with tracked changes or comments still in it: which version is meant is the author's call.
set -eu
[ $# -eq 2 ] || { echo "usage: sh skills/formbook-nz/scripts/docx-to-md.sh <draft.docx> <work-dir>"; exit 2; }
src=$1; work=$2
[ -f "$src" ] || { echo "no such file: $src"; exit 2; }
mkdir -p "$work"
xml=$(unzip -p "$src" word/document.xml 2>/dev/null) || { echo "$src is not a Word .docx file"; exit 2; }
if printf '%s' "$xml" | grep -q '<w:ins \|<w:del '; then
  echo "STOP: $src has tracked changes. Accept or reject them in Word, save, and run again."; exit 3
fi
if unzip -p "$src" word/comments.xml 2>/dev/null | grep -q '<w:comment '; then
  echo "NOTE: $src has comments; they are not carried into the filing. Check none is meant as text."
fi
pandoc -f docx -t gfm --wrap=none --extract-media="$work/media" -o "$work/source.md" "$src"
pandoc -f docx -t plain --wrap=none -o "$work/source.txt" "$src"
echo "wrote $work/source.md ($(wc -w < "$work/source.txt") words) and $work/source.txt"
[ -d "$work/media" ] && echo "NOTE: the draft has images ($work/media); the NZ templates take none: tell the user."
exit 0
