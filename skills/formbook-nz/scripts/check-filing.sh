#!/bin/sh
# check-filing.sh <doc-type-dir> <filing.md> <out-dir>      (run from the root of the formbook checkout)
# Render a New Zealand filing with its court's template and run the repo's checks on it (fb check: A4, margins,
# type size, fonts embedded, no overlapping lines, cover and page numbering, page limit, and every markdown block
# present in the PDF in order). The markdown is staged as usage/INPUT-<doctype>-90.md for the run; the staged
# files are removed and the folder's committed check stamp restored afterwards, so the checkout is left as it was.
# Writes <out-dir>/filing.pdf, <out-dir>/check.txt (the full report), <out-dir>/measure.txt (smallest type and
# line pitch, measure.sh) and <out-dir>/render.txt.
# Exit 0 only when the render has no warning and every check passes.
set -eu
[ $# -eq 3 ] || { echo "usage: sh skills/formbook-nz/scripts/check-filing.sh <doc-type-dir> <filing.md> <out-dir>"; exit 2; }
root=$(pwd)
[ -f "$root/tools/fb/Cargo.toml" ] || { echo "run this from the root of the formbook checkout"; exit 2; }
doc=${1%/}; md=$2; out=$3
case "$doc" in courts/new-zealand/*) ;; *) echo "not a New Zealand doc-type folder: $doc"; exit 2 ;; esac
[ -f "$doc/typst/main.typ" ] || { echo "$doc has no template (typst/main.typ)"; exit 2; }
[ -f "$md" ] || { echo "no such file: $md"; exit 2; }
id="$(basename "$doc")-90"
in="$doc/usage/INPUT-$id.md"; pdf="$doc/usage/OUTPUT-$id.typst.pdf"; stamp="$doc/usage/.check-typst.txt"
[ ! -e "$in" ] || { echo "$in already exists (an earlier run was interrupted?): delete it and run again"; exit 2; }
mkdir -p "$out"
saved=""
if [ -f "$stamp" ]; then saved=$(mktemp); cp "$stamp" "$saved"; fi
cleanup() {
  rm -f "$in" "$pdf"
  if [ -n "$saved" ]; then cp "$saved" "$stamp"; rm -f "$saved"; fi
}
trap cleanup EXIT
trap 'exit 130' INT TERM
cp "$md" "$in"
fb() {
  if [ -x "$root/tools/fb/target/release/fb" ]; then FB_ROOT="$root" "$root/tools/fb/target/release/fb" "$@"
  else FB_ROOT="$root" cargo run -q --release --manifest-path "$root/tools/fb/Cargo.toml" -- "$@"; fi
}
if ! fb render --deny-warnings "$doc" "usage/INPUT-$id.md" > "$out/render.txt" 2>&1; then
  grep -v '^$' "$out/render.txt" | tail -20
  echo "RENDER FAILED: read the message above (a template panic names the missing or wrong field)"
  exit 1
fi
status=0
fb check "$doc" --only "$id" > "$out/check.txt" 2>&1 || status=$?
cp "$pdf" "$out/filing.pdf"
sh "$(dirname "$0")/measure.sh" "$out/filing.pdf" > "$out/measure.txt"
grep -E '^ *(PASS|FAIL|SKIP|REPORTED) |^ {10}|^RESULT' "$out/check.txt" | grep -v 'XENG-\|not run for engine' \
  | sed 's/every page is US letter, 612 x 792 pt/every page is the paper size in the court'"'"'s eval.yaml (A4)/; s/no body text in the 1 in margins/no body text in the margins the court'"'"'s eval.yaml sets/' || true
cat "$out/measure.txt"
echo "wrote $out/filing.pdf ($(pdfinfo "$out/filing.pdf" | awk '/^Pages/{print $2}') pages) and $out/check.txt"
exit $status
