#!/bin/sh
# Compare the seven papers in this repository against the tree they were restated from, and prove
# that only header fields, reference initials and the appended lineage notes differ.
#
# usage:  sh tools/diff-source.sh                  fetch the source papers from the public AUF
#                                                  repository and grade against them (needs network)
#         sh tools/diff-source.sh --src DIR        grade against a local copy of that tree, where the
#                                                  papers sit at DIR/0*/paper.md
#
# The source is public: aevov/afolabi-unified-framework, branch master, directory papers/. SRC_SHA
# holds the digests read from that branch on 2026-12-12, so a run also detects the source having moved
# since the restatement was made.
#
# Two reads per paper: the removed lines, each of which must match an allowed field pattern, and the
# added lines, each of which must match an allowed field pattern or sit below the source's last line,
# which is where the dated lineage note is appended. A line matching neither is printed and fails the
# run, because that is the shape of an undocumented edit reaching print.
set -u
HERE=$(cd "$(dirname "$0")/.." && pwd)
BRANCH=master
OWNER=aevov
UP=afolabi-unified-framework
BASE="https://raw.githubusercontent.com/$OWNER/$UP/$BRANCH/papers"

SRC_SHA="
01_quantum_substrate_fallacy d7cc506fc4237d4c78946b4403f9bab21cd415a1e7e4ff974aff53635d8cbf75
02_distributed_coherence 4c8453cb1fc292feba61046df05a2201960018413a538e65aa35fd7a7ca4c4bb
03_beyond_dilution_refrigerator 83612cb59d259de1fd894f713ff2d4218dd8b2bf2646b1de12e41ef23aabb777
04_information_first_physics 372a722f81d06a372c79dc62b6fc0560a70c3a5f91ac69e16caed6eb388737ba
05_observer_hardware_equivalence 2806ae9febafb72560c3cfd2dd65e9276ef9ad2cbf05fba97780c78126134364
06_atemporal_indexing 1adc0178b40a19719e46349b1385844c905eda3b1dfbc5c7b09ac931ce1c7b25
07_spatial_phase_shifting 8ef5e33664497cf4663c8570acaefb53fea5b264ac7e48a17213a6c060b353d7
"

# The six header/footer fields the restatement replaces, plus reference lines whose author initial is
# corrected. Patterns are field-shaped rather than string-shaped, so nothing superseded is repeated here.
PAT_REMOVED='^(\*\*(Authors?)\*\*:|\*\*Affiliation\*\*:|\*\*Correspondence\*\*:|\*\*Status\*\*:|\*© |\*[A-Z][A-Za-z]+ [A-Z][A-Za-z]+ is a researcher|[0-9]+\. Afolabi, [A-Z]\. \(20[0-9]{2}\))'
# The replacement values, the preserved draft label, and the corrected reference initials.
PAT_ADDED='^(\*\*(Authors?)\*\*:|\*\*Affiliation\*\*:|\*\*Correspondence\*\*:|\*\*([Dd]raft )?[Ss]tatus\*\*:|\*© |\*[A-Z][A-Za-z]+ [A-Z][A-Za-z]+ writes|[0-9]+\. Afolabi, [A-Z]\. \(20[0-9]{2}\))'

SRC=
case "${1:-}" in
    "")        SRC= ;;
    --src)     SRC=${2:-} ;;
    -*)        echo "usage: sh tools/diff-source.sh [--src DIR]"; exit 2 ;;
    *)         SRC=$1 ;;
esac

FAILS=0
tmp=$(mktemp -d "${TMPDIR:-/tmp}/pilos-src-XXXXXX") || { echo "mktemp failed" >&2; exit 1; }
trap 'rm -rf "$tmp"' EXIT INT TERM

if [ -n "$SRC" ]; then
    [ -d "$SRC" ] || { echo "no source tree at $SRC"; exit 1; }
    echo "source: $SRC (local copy)"
else
    echo "source: https://github.com/$OWNER/$UP/tree/$BRANCH/papers (fetching)"
    for n in $(printf '%s\n' "$SRC_SHA" | awk 'NF==2 {print $1}'); do
        curl -sL --max-time 40 -o "$tmp/$n.md" "$BASE/$n/paper.md" || echo "fetch failed: $n"
    done
    SRC=$tmp
fi

printf '%-34s %7s %9s %8s %6s %6s\n' paper source restated removed added stray
for n in $(printf '%s\n' "$SRC_SHA" | awk 'NF==2 {print $1}'); do
    want=$(printf '%s\n' "$SRC_SHA" | awk -v k="$n" '$1==k {print $2}')
    sfile="$SRC/$n/paper.md"
    [ -f "$sfile" ] || sfile="$SRC/$n.md"
    dfile="$HERE/papers/$n/paper.md"
    if [ ! -f "$sfile" ] || [ ! -f "$dfile" ]; then
        printf '%-34s missing source or restated file  <-- FAIL\n' "$n"
        FAILS=$((FAILS + 1))
        continue
    fi
    got=$(sha256sum "$sfile" | cut -d' ' -f1)
    if [ "$got" != "$want" ]; then
        printf '%-34s source digest %s is not the 2026-12-12 value  <-- FAIL\n' "$n" "$(printf '%s' "$got" | cut -c1-16)"
        FAILS=$((FAILS + 1))
        continue
    fi
    sl=$(wc -l < "$sfile" | tr -d ' ')
    dl=$(wc -l < "$dfile" | tr -d ' ')
    diff --unchanged-line-format= --old-line-format='- %dn %L' --new-line-format='+ %dn %L' \
        "$sfile" "$dfile" > "$tmp/$n.diff" 2>/dev/null
    rem=0; add=0; stray=0
    while IFS= read -r l; do
        kind=$(printf '%s' "$l" | cut -c1)
        rest=$(printf '%s\n' "$l" | cut -c3-)
        ln=$(printf '%s\n' "$rest" | cut -d' ' -f1)
        body=$(printf '%s\n' "$rest" | cut -d' ' -f2-)
        case "$kind" in
            -)
                rem=$((rem + 1))
                if ! printf '%s\n' "$body" | grep -qE "$PAT_REMOVED"; then
                    printf '    REMOVED-UNDECLARED %s line %s\n' "$n" "$ln"
                    stray=$((stray + 1))
                fi ;;
            +)
                add=$((add + 1))
                if [ "$ln" -le "$sl" ] && ! printf '%s\n' "$body" | grep -qE "$PAT_ADDED"; then
                    printf '    ADDED-UNDECLARED %s line %s\n' "$n" "$ln"
                    stray=$((stray + 1))
                fi ;;
        esac
    done < "$tmp/$n.diff"
    if [ "$stray" != 0 ]; then
        printf '%-34s %7s %9s %8s %6s %6s  <-- FAIL\n' "$n" "$sl" "$dl" "$rem" "$add" "$stray"
        FAILS=$((FAILS + 1))
    else
        printf '%-34s %7s %9s %8s %6s %6s  ok\n' "$n" "$sl" "$dl" "$rem" "$add" "$stray"
    fi
done

if [ "$FAILS" -gt 0 ]; then
    echo "RESULT FAIL ($FAILS)"
    exit 1
fi
echo "RESULT PASS (every difference is a declared field or an appended lineage note)"
exit 0
