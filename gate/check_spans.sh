#!/bin/sh
# Shared-span read: does the draft reproduce wording that belongs to the private corpus?
#
# The clause is graded as N-word spans rather than one fixed string, so a paraphrase that shifts a word
# still lands. Two inputs come from the environment and neither is stored in this repository:
#
#   PRIV       the directory holding the corpus whose wording is protected
#   PRIV_DOCS  the space-separated files inside it that carry that wording
#
# Which documents those are is not published: the point of the clause is that the wording is not
# available to be reproduced, and naming the files that hold it would narrow the search for someone who
# does not have them. When either input is missing the script prints `skip` and exits 3, so a run in a
# fresh clone reports that the read did not happen instead of reporting a zero that was never measured.
#
# The private text is read at run time and never written into a file in this lane. Output names draft
# locations only: a shared span is by construction present in the draft, so printing it adds nothing.
#
# Run: sh check_spans.sh <draft-dir> [min-n]              prints the count of shared spans
#      sh check_spans.sh <draft-dir> [min-n] --report     prints the draft lines too
set -u
HERE=$(cd "$(dirname "$0")" && pwd)
DRAFT=${1:-"$HERE/.."}
MINN=${2:-8}
PRIV=${PRIV:-}
PRIV_DOCS=${PRIV_DOCS:-}

words() { tr '[:upper:]' '[:lower:]' | tr -cs '[:alnum:]' '\n' | sed '/^$/d'; }

shingles() { # n, from stdin
    awk -v n="$1" '{ t[NR] = $0 } END {
        if (NR >= n) for (i = 1; i + n - 1 <= NR; i++) {
            s = t[i]; for (j = 1; j < n; j++) s = s " " t[i + j]; print s
        }
    }'
}

if [ ! -d "$DRAFT" ]; then echo "no draft tree at $DRAFT" >&2; echo 0; exit 1; fi
if [ -z "$PRIV" ] || [ -z "$PRIV_DOCS" ]; then
    echo "corpus inputs not supplied (needs PRIV and PRIV_DOCS): the span read did not run" >&2
    echo skip
    exit 3
fi
if [ ! -d "$PRIV" ]; then echo "no private corpus directory" >&2; echo "?"; exit 1; fi

tmp=$(mktemp -d "${TMPDIR:-/tmp}/spanread-XXXXXX") || { echo "mktemp failed" >&2; echo "?"; exit 1; }
for f in $PRIV_DOCS; do
    [ -f "$PRIV/$f" ] && cat "$PRIV/$f" >> "$tmp/private.raw"
done
if [ ! -s "$tmp/private.raw" ]; then
    echo "named corpus files produced no text" >&2
    rm -rf "$tmp"; echo "?"; exit 1
fi

find "$DRAFT" -type f -name '*.md' -print0 | xargs -0 cat > "$tmp/draft.raw" 2>/dev/null

words < "$tmp/private.raw" | shingles "$MINN" | LC_ALL=C sort -u > "$tmp/private.spans"
words < "$tmp/draft.raw"   | shingles "$MINN" | LC_ALL=C sort -u > "$tmp/draft.spans"
shared=$(LC_ALL=C comm -12 "$tmp/private.spans" "$tmp/draft.spans" | wc -l | tr -d ' ')

if [ "${3:-}" = "--report" ] && [ "$shared" != "0" ]; then
    LC_ALL=C comm -12 "$tmp/private.spans" "$tmp/draft.spans" > "$tmp/shared.txt"
    while IFS= read -r span; do
        [ -z "$span" ] && continue
        grep -rinF -- "$span" "$DRAFT" 2>/dev/null | head -2 | sed 's/^/  SHARED /'
    done < "$tmp/shared.txt"
fi

# Longest shared run, so a 9-word overlap is not reported as merely an 8-word one.
worst=$MINN
n=$MINN
while [ "$n" -lt 24 ]; do
    n=$((n + 1))
    words < "$tmp/private.raw" | shingles "$n" | LC_ALL=C sort -u > "$tmp/p.$n"
    words < "$tmp/draft.raw"   | shingles "$n" | LC_ALL=C sort -u > "$tmp/d.$n"
    c=$(LC_ALL=C comm -12 "$tmp/p.$n" "$tmp/d.$n" | wc -l | tr -d ' ')
    [ "$c" = "0" ] && break
    worst=$n
done
echo "shared ${MINN}-word spans: $shared | longest shared run: ${worst} words" >&2
echo "$shared"
rm -rf "$tmp"
[ "$shared" = "0" ]
exit $?
