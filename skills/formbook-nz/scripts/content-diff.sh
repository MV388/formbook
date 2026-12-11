#!/bin/sh
# content-diff.sh <source.txt|draft.docx> <filing.pdf> [--allow WORD ...]
# Proves nothing of the author's text was lost on the way from the Word draft to the PDF: every word of the source
# (counted, so a word used 5 times must appear 5 times) must be in the PDF. Order is not compared here, because
# footnotes move to the foot of the page and heading details move onto the cover sheet; the order of the body is
# what fb check's content gate (DEF-CONT-001) proves, against the markdown.
# Ignored: case, punctuation, and bare numbers of 1 to 3 digits (typed paragraph and footnote numbers, which the
# template regenerates). Prints the missing words and the passages they come from. Exit 0 when none is missing.
# --allow lists words the rules required changing (one entry per occurrence: "twelve twelve" for 2), e.g. a number
# put in figures (High Court r 5.15); they are reported as allowed, and anything else missing still fails.
set -eu
[ $# -ge 2 ] || { echo "usage: sh skills/formbook-nz/scripts/content-diff.sh <source.txt|draft.docx> <filing.pdf> [--allow WORD ...]"; exit 2; }
src=$1; pdf=$2; shift 2
allow=""
if [ $# -gt 0 ]; then
  [ "$1" = "--allow" ] || { echo "unknown option: $1"; exit 2; }
  shift; allow="$*"
fi
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
case "$src" in
  *.docx) pandoc -f docx -t plain --wrap=none -o "$tmp/src.txt" "$src" ;;
  *) cp "$src" "$tmp/src.txt" ;;
esac
pdftotext -enc UTF-8 "$pdf" "$tmp/pdf.txt"
words() {
  LC_ALL=C.UTF-8 gawk '{
    $0 = tolower($0); $0 = gensub(/([0-9]),([0-9])/, "\\1\\2", "g")
    n = split($0, a, /[^[:alnum:]$%]+/)
    for (i = 1; i <= n; i++) if (a[i] != "" && a[i] !~ /^[0-9]{1,3}$/) print a[i]
  }' "$1"
}
words "$tmp/src.txt" | sort | uniq -c | awk '{print $2, $1}' | sort > "$tmp/src.cnt"
words "$tmp/pdf.txt" | sort | uniq -c | awk '{print $2, $1}' | sort > "$tmp/pdf.cnt"
join -a 1 -e 0 -o 0,1.2,2.2 "$tmp/src.cnt" "$tmp/pdf.cnt" | awk '$2 > $3 {print $1, $2 - $3}' > "$tmp/missing"
# words the rules required changing: take them off the missing list, one occurrence per entry
printf '%s\n' $allow | LC_ALL=C.UTF-8 gawk 'NF { print tolower($0) }' | sort | uniq -c | awk '{print $2, $1}' | sort > "$tmp/allow.cnt"
join -a 1 -e 0 -o 0,1.2,2.2 "$tmp/missing" "$tmp/allow.cnt" | awk '$2 > $3 {print $1, $2 - $3}' > "$tmp/missing.left"
used=$(join -o 0,1.2,2.2 "$tmp/missing" "$tmp/allow.cnt" | awk '{u = ($2 < $3 ? $2 : $3); if (u > 0) printf "%s%s x%d", (n++ ? ", " : ""), $1, u}')
mv "$tmp/missing.left" "$tmp/missing"
total=$(awk '{s += $2} END {print s + 0}' "$tmp/src.cnt")
extra=$(join -a 2 -e 0 -o 0,1.2,2.2 "$tmp/src.cnt" "$tmp/pdf.cnt" | awk '$3 > $2 {s += $3 - $2} END {print s + 0}')
if [ -s "$tmp/missing" ]; then
  echo "MISSING from the PDF: $(awk '{s += $2} END {print s}' "$tmp/missing") of $total source words:"
  awk '{printf "%s%s x%s", (NR > 1 ? ", " : "  "), $1, $2} END {print ""}' "$tmp/missing"
  # the passages: runs of source words that an ordered comparison with the PDF finds deleted, where missing
  # words (each counted once, in source order) make up at least 30% of the run; text that only moved is not shown
  echo "in these passages of the source:"
  words "$tmp/src.txt" > "$tmp/src.seq"; words "$tmp/pdf.txt" > "$tmp/pdf.seq"
  diff "$tmp/src.seq" "$tmp/pdf.seq" | awk -v miss="$tmp/missing" '
    BEGIN { while ((getline l < miss) > 0) { split(l, a, " "); m[a[1]] = a[2] } }
    function flush() { if (n > 0 && hit >= 0.3 * n) print "  ... " run " ..."; run = ""; hit = 0; n = 0 }
    /^</ { w = substr($0, 3); run = run (run == "" ? "" : " ") w; n++; if (m[w] > 0) { hit++; m[w]-- }; next }
    { flush() }
    END { flush() }'
  echo "RESULT: CONTENT FAIL"
  exit 1
fi
if [ -n "$used" ]; then echo "every source word is in the PDF but these, changed as the rules require (--allow): $used"
else echo "every one of the $total source words is in the PDF"; fi
echo "the PDF adds $extra words (cover sheet, numbering, closing blocks)"
echo "RESULT: CONTENT PASS"
