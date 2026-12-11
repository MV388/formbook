#!/bin/sh
# measure.sh <filing.pdf>
# Two measurements the repo's checks do not make, for the rules that set them (Court of Appeal r 9(2): every line
# at least 12 point; r 40E(3)(b) and Supreme Court r 8(2): at least 1.5 line spacing):
#   - the smallest type: the smallest text line, as a type size (Liberation Serif, a 12 pt line is 10.72 pt high
#     in pdftotext's boxes); a line that is only a footnote number (a superscript mark) is left out;
#   - the smallest line pitch: the least distance between the baselines of 2 lines on a page that overlap across
#     the page (lines side by side, as in the cover's 2 columns, are not compared).
# At 12 pt, Word's "1.5 lines" is 20.7 pt and "single" 13.8 pt.
set -eu
[ $# -eq 1 ] || { echo "usage: sh skills/formbook-nz/scripts/measure.sh <filing.pdf>"; exit 2; }
tmp=$(mktemp); trap 'rm -f "$tmp"' EXIT
pdftotext -bbox-layout "$1" "$tmp"
LC_ALL=C gawk '
  /<page /    { pg++ }
  /<line /    { match($0, /xMin="([0-9.]+)" yMin="([0-9.]+)" xMax="([0-9.]+)" yMax="([0-9.]+)"/, a)
                n++; P[n] = pg; X0[n] = a[1]; X1[n] = a[3]; Y[n] = a[4]; H[n] = a[4] - a[2]; T[n] = "" }
  /<word /    { w = $0; sub(/^.*">/, "", w); sub(/<\/word>.*$/, "", w); T[n] = T[n] (T[n] == "" ? "" : " ") w }
  END {
    minh = 1e9; minp = 1e9
    for (i = 1; i <= n; i++) {
      if (T[i] ~ /^[0-9]{1,3}$/) continue                      # a footnote number alone
      if (H[i] < minh) { minh = H[i]; hp = P[i]; ht = T[i] }
      for (j = 1; j <= n; j++) {
        if (P[j] != P[i] || j == i) continue
        d = Y[j] - Y[i]
        if (d <= 1 || T[j] ~ /^[0-9]{1,3}$/) continue
        if (X0[i] < X1[j] && X0[j] < X1[i] && d < minp) { minp = d; pp = P[i]; pt = T[i] }
      }
    }
    printf "smallest type: %.1f pt (page %d: \"%s\")\n", minh / 10.7168 * 12, hp, substr(ht, 1, 50)
    printf "smallest line pitch: %.1f pt (page %d, below \"%s\")\n", minp, pp, substr(pt, 1, 50)
  }' "$tmp"
