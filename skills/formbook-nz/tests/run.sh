#!/bin/sh
# run.sh: the formbook-nz skill's regression tests (run from the root of the formbook checkout):
#   sh skills/formbook-nz/tests/run.sh
# Each case folder holds an unformatted Word draft (draft.docx), the filing.md the skill made from it, the doc-type
# folder (doc), the words the rules required changing (allow) and the compliance report (compliance.md). For each
# case: convert the draft, render and check filing.md (every check must pass), and prove every word of the draft is
# in the PDF. Then 2 cases that must fail: a filing with a sentence dropped (the content check must catch it, though
# the repo's checks pass) and Supreme Court submissions without the publication certificate (the render must stop).
set -eu
here=$(cd "$(dirname "$0")" && pwd)
s="$here/../scripts"
work=$(mktemp -d); trap 'rm -rf "$work"' EXIT
fails=0
before=$(git status --porcelain -- courts; find courts -name "INPUT-*-90.md" -o -name "OUTPUT-*-90.typst.pdf")
sums=$(git ls-files -m -- courts | xargs -r sha256sum)
ok()  { echo "  ok    $1"; }
bad() { echo "  FAIL  $1"; fails=$((fails + 1)); }
for case in "$here"/*/; do
  name=$(basename "$case"); doc=$(cat "$case/doc"); w="$work/$name"
  echo "$name ($doc)"
  if sh "$s/docx-to-md.sh" "$case/draft.docx" "$w" > "$w.convert.txt" 2>&1; then ok "draft converted"; else bad "draft not converted"; cat "$w.convert.txt"; continue; fi
  if sh "$s/check-filing.sh" "$doc" "$case/filing.md" "$w/out" > "$w.check.txt" 2>&1; then ok "$(grep '^RESULT' "$w.check.txt")"
  else bad "checks: $(grep -E '^RESULT|RENDER FAILED' "$w.check.txt" || true)"; grep '^ *FAIL' "$w.check.txt" || true; continue; fi
  sed 's/^/        /' "$w/out/measure.txt"
  # shellcheck disable=SC2046
  if sh "$s/content-diff.sh" "$w/source.txt" "$w/out/filing.pdf" --allow $(cat "$case/allow") > "$w.content.txt" 2>&1; then ok "content: every word of the draft is in the PDF"
  else bad "content"; cat "$w.content.txt"; fi
done
echo "negative cases (sc-submissions)"
c="$here/sc-submissions"; doc=$(cat "$c/doc"); w="$work/neg"; mkdir -p "$w"
sh "$s/docx-to-md.sh" "$c/draft.docx" "$w/src" > /dev/null
sed 's/ A signed letter to the same effect was posted on 3 March 2026 and received on 5 March 2026\.//' "$c/filing.md" > "$w/dropped.md"
if sh "$s/check-filing.sh" "$doc" "$w/dropped.md" "$w/out1" > /dev/null 2>&1 && ! sh "$s/content-diff.sh" "$w/src/source.txt" "$w/out1/filing.pdf" > "$w/c1.txt" 2>&1 \
   && grep -q 'signed letter to the same effect was posted' "$w/c1.txt"; then ok "a dropped sentence is caught, and the passage shown"
else bad "a dropped sentence was not caught"; fi
grep -v '^certificate:' "$c/filing.md" > "$w/nocert.md"
if ! sh "$s/check-filing.sh" "$doc" "$w/nocert.md" "$w/out2" > "$w/c2.txt" 2>&1 && grep -q 'Practice Note 2023 para 6(2)' "$w/c2.txt"; then ok "submissions without the publication certificate are refused"
else bad "submissions without the certificate rendered"; fi
after=$(git status --porcelain -- courts; find courts -name "INPUT-*-90.md" -o -name "OUTPUT-*-90.typst.pdf")
if [ "$before" = "$after" ] && [ "$sums" = "$(git ls-files -m -- courts | xargs -r sha256sum)" ]; then ok "the checkout's courts/ is as it was before the tests"
else bad "the tests left courts/ changed"; git status --short -- courts; fi
[ "$fails" -eq 0 ] && echo "TESTS OK" || { echo "TESTS FAILED: $fails"; exit 1; }
