#!/bin/sh
# Publication gate for the philosophy-of-intelligence repository and its Space.
#
# usage:  sh check_ip.sh                 grade the tree this gate lives in
#         sh check_ip.sh --draft DIR     grade another tree (the Space candidate tree, for example)
#         sh check_ip.sh --fires         prove each clause pattern can fire somewhere real
#         sh check_ip.sh --mutant        prove each clause fires on one synthetic line
#         sh check_ip.sh --all           grade, then the supporting counts, then the synthetic lines
#
# A zero is accepted only when the clause that produced it is known to be able to fire, and an exemption
# is accepted only while the exact text it names is still on the exact line it names. Both failure shapes
# are therefore caught: a pattern that matches nothing anywhere, and a blanket exemption left behind after
# the line it covered changed.
#
# Reads and their file sets:
#
#   clause families   every markdown file in the tree (plus *.html and *.txt when SCAN_MODE=site)
#   locator read      every file in the tree, whatever its extension, so the scripts published alongside
#                     this gate are graded by the same path shapes the prose is
#
# Environment overrides. The corpus variables name material that is not in this repository and is not
# published here; a fresh clone therefore reports those reads as not run rather than as zeroes.
#
#   DRAFT        tree to grade                  (default: the directory containing gate/)
#   PRIV         corpus whose wording is protected, read only
#   PRIV_DOCS    files inside PRIV that carry that wording (read by check_spans.sh)
#   WITNESS      a tree known to share that wording, which is what shows the span read can report a hit
#   SRC          unswept source papers, which is what shows the name clause can report a hit
#   SCAN_MODE    md (default) or site, which also reads *.html and *.txt
#   EXEMPT       exemption table, tab-separated: clause, relpath, line, literal, reason
#   GATE_ENV     a file of assignments for the variables above, read before they take their defaults
#
# GATE_ENV points at the operator's record of where the protected material sits. It is deliberately kept
# outside every tree this gate grades: the locator read below scans every file in the tree, and a file of
# filing paths inside it is exactly what that read reports. On the host that holds the corpus the run is
# `sh gate/check_ip.sh --all` with GATE_ENV set to that file, and the reads it prints are in PROVENANCE.md.
#
# Exit status is 0 only when every read that ran passed. Reads that did not run are counted and named in
# the verdict line: a pass that quietly skipped a check is the failure shape this read exists to avoid.
set -u
HERE=$(cd "$(dirname "$0")" && pwd)
[ -n "${GATE_ENV:-}" ] && [ -f "$GATE_ENV" ] && . "$GATE_ENV"
. "$HERE/clauses.sh"

DRAFT=${DRAFT:-"$HERE/.."}
PRIV=${PRIV:-}
PRIV_DOCS=${PRIV_DOCS:-}
WITNESS=${WITNESS:-}
SRC=${SRC:-}
EXEMPT=${EXEMPT:-"$HERE/exemptions.tsv"}
SCAN_MODE=${SCAN_MODE:-md}
# check_spans.sh runs as a child process and needs the corpus inputs in its environment.
export PRIV PRIV_DOCS WITNESS SRC SCAN_MODE
FAILS=0
SKIPPED=0

HITS=$(mktemp -d "${TMPDIR:-/tmp}/pilos-hits-XXXXXX") || { echo "mktemp failed" >&2; exit 1; }
trap 'rm -rf "$HITS"' EXIT INT TERM

findfiles() { # dir
    if [ "$SCAN_MODE" = site ]; then
        find "$1" -type f \( -name '*.md' -o -name '*.html' -o -name '*.txt' \)
    else
        find "$1" -type f -name '*.md'
    fi
}

# printf, not echo: /bin/sh here is dash, whose echo interprets the \b sequences in these patterns as
# backspace characters, which silently turns a word-boundary clause into one that cannot fire.
clause_re() {
    case "$1" in
        A_UNITS)     printf '%s\n' "$RE_UNITS" ;;
        A_LEDGER)    printf '%s\n' "$RE_LEDGER" ;;
        A_TOPOLOGY)  printf '%s\n' "$RE_TOPOLOGY" ;;
        A_DEVICE)    printf '%s\n' "$RE_DEVICE" ;;
        B_DEVICE)    printf '%s\n' "$RE_DEVICE_SCOPE" ;;
        B_PRICE)     printf '%s\n' "$RE_PRICE" ;;
        B_PART)      printf '%s\n' "$RE_PART" ;;
        T_TRACE)     printf '%s\n' "$RE_TRACE" ;;
        T_EMAIL)     printf '%s\n' "$RE_EMAIL" ;;
        T_HOST)      printf '%s\n' "$RE_HOST" ;;
        N_NAME)      printf '%s\n' "$RE_NAME" ;;
        N_DIRECTION) printf '%s\n' "$RE_DIRECTION" ;;
        *)           printf '%s\n' "" ;;
    esac
}

# path<TAB>line<TAB>text, one row per raw hit. Paths are relative to the tree root so an exemption row
# still applies when the tree is copied or renamed.
clause_hits() { # clause dir
    _c=$1
    _d=$2
    [ -d "$_d" ] || return 0
    case "$_c" in
        A_DEFINITION) return 0 ;;
        A_ISA)
            findfiles "$_d" | while IFS= read -r _f; do
                awk 'BEGIN {
                        n = split("step fold unfold stream couple resonate pulse amplify train bridge seed", w, " ")
                        for (i = 1; i <= n; i++) prim[w[i]] = 1
                     }
                     {
                        l = tolower($0); gsub(/[^a-z ]/, " ", l)
                        delete seen; c = 0
                        m = split(l, t, " ")
                        for (i = 1; i <= m; i++) if (t[i] in prim && !(t[i] in seen)) { seen[t[i]] = 1; c++ }
                        if (c >= 2) printf "%s\t%s\t%s\n", FILENAME, FNR, $0
                     }' "$_f"
            done | sed "s|^$_d/||"
            return 0 ;;
        T_EMAIL)
            findfiles "$_d" | while IFS= read -r _f; do
                grep -inE "$RE_EMAIL" -- "$_f" 2>/dev/null | while IFS= read -r _l; do
                    _ln=${_l%%:*}
                    _tx=${_l#*:}
                    _bad=0
                    for _a in $(printf '%s\n' "$_tx" | grep -oE "$RE_EMAIL"); do
                        [ "$_a" != "$ALLOWED_EMAIL" ] && _bad=1
                    done
                    [ "$_bad" = 1 ] && printf '%s\t%s\t%s\n' "${_f#"$_d"/}" "$_ln" "$_tx"
                done
            done
            return 0 ;;
    esac
    _re=$(clause_re "$_c")
    [ -n "$_re" ] || return 0
    findfiles "$_d" | while IFS= read -r _f; do
        grep -inE -- "$_re" "$_f" 2>/dev/null | while IFS= read -r _l; do
            printf '%s\t%s\t%s\n' "${_f#"$_d"/}" "${_l%%:*}" "${_l#*:}"
        done
    done
}

# The locator read: same pattern as T_HOST, every file rather than only markdown. The gate's own scripts
# and tools/diff-source.sh are published, and a filing locator inside one of them is a disclosure in the
# same way one in a paragraph is.
locator_hits() { # dir
    _d=$1
    [ -d "$_d" ] || return 0
    find "$_d" -type f | while IFS= read -r _f; do
        grep -inE -- "$RE_HOST" "$_f" 2>/dev/null | while IFS= read -r _l; do
            printf '%s\t%s\t%s\n' "${_f#"$_d"/}" "${_l%%:*}" "${_l#*:}"
        done
    done
}

# An exemption row is: clause <TAB> relpath <TAB> line <TAB> literal <TAB> reason.
# It applies only while the literal is on that line of that file; a row that no longer matches the text it
# names fails the run, so an exemption cannot outlive its case.
exempt_audit() { # -> clause<TAB>relpath<TAB>line<TAB>status
    [ -s "$EXEMPT" ] || return 0
    grep -v '^[[:space:]]*#' "$EXEMPT" | awk -F'\t' 'NF >= 4' | \
    while IFS=$(printf '\t') read -r _c _p _l _x _rest; do
        [ -n "$_c" ] || continue
        if [ ! -f "$DRAFT/$_p" ]; then
            printf '%s\t%s\t%s\tMISSING\n' "$_c" "$_p" "$_l"
        elif sed -n "${_l}p" "$DRAFT/$_p" | grep -qF -- "$_x"; then
            printf '%s\t%s\t%s\tOK\n' "$_c" "$_p" "$_l"
        else
            printf '%s\t%s\t%s\tSTALE\n' "$_c" "$_p" "$_l"
        fi
    done
}

# Raw hits minus the hits a verified exemption covers. The join is a substring test, so it is done in awk
# rather than by comparing two sorted lists.
grade_clause() { # clause dir -> path<TAB>line<TAB>text for hits that still count
    _c=$1
    _d=$2
    _h="$HITS/$_c.hits"
    clause_hits "$_c" "$_d" > "$_h"
    if [ -s "$EXEMPT" ]; then
        awk -F'\t' -v C="$_c" '
            NR == FNR { if (NF >= 4 && $1 == C && $0 !~ /^[[:space:]]*#/) { m++; p[m] = $2; l[m] = $3 + 0; x[m] = $4 } next }
            { cov = 0
              for (i = 1; i <= m; i++)
                  if ($1 == p[i] && $2 + 0 == l[i] && index($3, x[i]) > 0) cov = 1
              if (!cov) print
            }' "$EXEMPT" "$_h"
    else
        cat "$_h"
    fi
}

count() { grep -c '' ; }

# Prints 0 when the draft shares no span, N when it shares N, and skip when the corpus inputs were not
# supplied. `skip` is never treated as a pass by the caller.
span_grade() { # dir
    if [ -z "$PRIV" ] || [ -z "${PRIV_DOCS:-}" ]; then
        printf 'skip\n'
        return 0
    fi
    sh "$HERE/check_spans.sh" "$1" 8 2>/dev/null | tail -1
}

grade_draft() {
    if [ ! -d "$DRAFT" ]; then
        echo "no draft tree at $DRAFT"
        return 1
    fi
    _n=$(findfiles "$DRAFT" | count)
    _a=$(find "$DRAFT" -type f | count)
    echo "grade: $DRAFT"
    echo "       $_n markdown files of $_a total, mode $SCAN_MODE"
    for c in $ALL_CLAUSES; do
        if [ "$c" = "A_DEFINITION" ]; then
            s=$(span_grade "$DRAFT")
            case "$s" in
                0)    printf '  %-12s 0\n' "$c" ;;
                skip) printf '  %-12s not run: the protected corpus is not in this clone (set PRIV and PRIV_DOCS)\n' "$c"
                      SKIPPED=$((SKIPPED + 1)) ;;
                ?)    printf '  %-12s unreadable  <-- FAIL\n' "$c"; FAILS=$((FAILS + 1)) ;;
                *)    printf '  %-12s %s shared spans with the protected corpus  <-- FAIL\n' "$c" "$s"
                      FAILS=$((FAILS + 1)) ;;
            esac
            continue
        fi
        clause_hits "$c" "$DRAFT" > "$HITS/$c.raw"
        grade_clause "$c" "$DRAFT" > "$HITS/$c.net"
        e=$(count < "$HITS/$c.raw")
        g=$(count < "$HITS/$c.net")
        x=$((e - g))
        if [ "$g" = "0" ]; then
            if [ "$x" -gt 0 ]; then
                printf '  %-12s 0  (raw %s, exempted %s)\n' "$c" "$e" "$x"
            else
                printf '  %-12s 0\n' "$c"
            fi
        else
            printf '  %-12s %s  <-- FAIL\n' "$c" "$g"
            sed 's/\t/: /; s/\t/ | /' < "$HITS/$c.net" | head -6 | cut -c1-150 | sed 's/^/    /'
            FAILS=$((FAILS + 1))
        fi
    done
    l=$(locator_hits "$DRAFT")
    if [ -z "$l" ]; then
        printf '  %-12s 0  (every file, any extension)\n' S_LOCATOR
    else
        printf '  %-12s %s  <-- FAIL\n' S_LOCATOR "$(printf '%s\n' "$l" | count)"
        printf '%s\n' "$l" | sed 's/\t/: /; s/\t/ | /' | head -6 | cut -c1-150 | sed 's/^/    /'
        FAILS=$((FAILS + 1))
    fi
    a=$(exempt_audit)
    if [ -n "$a" ]; then
        echo "  exemption rows (each must match the text on the line it names):"
        printf '%s\n' "$a" | while IFS=$(printf '\t') read -r _c _p _l _s; do
            printf '    %-12s %-40s line %-5s %s\n' "$_c" "$_p" "$_l" "$_s"
        done
        _stale=$(printf '%s\n' "$a" | grep -cE '	(STALE|MISSING)$')
        if [ "$_stale" != "0" ]; then
            printf '  %-12s %s rows do not match the line they name  <-- FAIL\n' EXEMPT "$_stale"
            FAILS=$((FAILS + 1))
        fi
    fi
}

fires() {
    echo "fires: does each pattern fire on material that carries it?"
    if [ -z "$PRIV" ] || [ ! -d "$PRIV" ]; then
        echo "  group A, group B, trace and locator counts: not run, no corpus supplied (set PRIV)"
        SKIPPED=$((SKIPPED + 4))
    else
        for c in $CLAUSE_A; do
            [ "$c" = "A_DEFINITION" ] && continue
            p=$(clause_hits "$c" "$PRIV" | count)
            if [ "$p" = "0" ]; then
                printf '  %-12s corpus=0  <-- FAIL: pattern cannot fire\n' "$c"
                FAILS=$((FAILS + 1))
            else
                printf '  %-12s corpus=%s\n' "$c" "$p"
            fi
        done
        for c in $CLAUSE_B; do
            p=$(clause_hits "$c" "$PRIV" | count)
            w=$(clause_hits "$c" "$WITNESS" | count)
            if [ "$p" = "0" ] && [ "$w" = "0" ]; then
                printf '  %-12s corpus=0 witness=0  <-- FAIL: pattern cannot fire\n' "$c"
                FAILS=$((FAILS + 1))
            else
                printf '  %-12s corpus=%s witness=%s\n' "$c" "$p" "$w"
            fi
        done
        for c in T_TRACE T_HOST T_EMAIL S_LOCATOR; do
            if [ "$c" = "S_LOCATOR" ]; then
                p=$(locator_hits "$PRIV" | count)
            else
                p=$(clause_hits "$c" "$PRIV" | count)
            fi
            printf '  %-12s corpus=%s  (a zero on the graded tree is the requirement)\n' "$c" "$p"
            if [ "$p" = "0" ]; then
                printf '               <-- FAIL: pattern cannot fire\n'
                FAILS=$((FAILS + 1))
            fi
        done
    fi
    if [ -z "$WITNESS" ] || [ ! -d "$WITNESS" ]; then
        echo "  A_DEFINITION   : not run, no witness tree supplied (set WITNESS)"
        SKIPPED=$((SKIPPED + 1))
    else
        s=$(span_grade "$WITNESS")
        if [ "$s" = "0" ] || [ "$s" = "skip" ] || [ "$s" = "?" ]; then
            printf '  %-12s witness shared spans = %s  <-- FAIL: span read cannot fire\n' A_DEFINITION "$s"
            FAILS=$((FAILS + 1))
        else
            printf '  %-12s witness shared spans = %s\n' A_DEFINITION "$s"
        fi
    fi
    if [ -z "$SRC" ] || [ ! -d "$SRC" ]; then
        echo "  N_NAME         : not run, no unswept source supplied (set SRC)"
        SKIPPED=$((SKIPPED + 1))
    else
        r=$(clause_hits N_NAME "$SRC" | count)
        if [ "$r" = "0" ]; then
            printf '  %-12s unswept source papers=0  <-- FAIL: pattern cannot fire\n' N_NAME
            FAILS=$((FAILS + 1))
        else
            printf '  %-12s unswept source papers=%s  (the graded tree must read 0)\n' N_NAME "$r"
        fi
    fi
    printf '  %-12s no tree in the estate states an inverted derivation; the pattern is proven by --mutant\n' N_DIRECTION
}

# One synthetic line per clause, appended to a copy of the tree under review. The locator probe is built
# at run time from two halves, because any published file that spelled a filing path out in one piece
# would be the hit this read exists to report.
mutant() {
    if [ ! -d "$DRAFT" ]; then
        echo "no draft tree to mutate at $DRAFT"
        return 1
    fi
    work=$(mktemp -d "${TMPDIR:-/tmp}/pilos-mut-XXXXXX") || { echo "mktemp failed"; return 1; }
    cp -a "$DRAFT/." "$work/" || { echo "copy failed"; rm -rf "$work"; return 1; }
    probe="$work/zz-mutant-probe.md"
    printf '# Mutant probe\n' > "$probe"
    echo "mutant: one synthetic line per clause, appended to a copy of the graded tree"
    for c in $ALL_CLAUSES; do
        [ "$c" = "A_DEFINITION" ] && continue
        eval "tok=\${MUT_$c}"
        printf '%s\n' "$tok" >> "$probe"
        n=$(clause_hits "$c" "$work" | count)
        if [ "$n" = "0" ]; then
            printf '  %-12s mutant NOT detected  <-- FAIL\n' "$c"
            FAILS=$((FAILS + 1))
        else
            printf '  %-12s mutant fired at %s\n' "$c" "$n"
        fi
        sed -i '$d' "$probe"
    done
    rm -f "$probe"
    lp=$(printf '%s%s%s\n' 'the source sits at ' '/ho''me/' '/operator/private-docs')
    mkdir -p "$work/tools"
    printf '#!/bin/sh\n# %s\n' "$lp" > "$work/tools/zz-mutant-locator.sh"
    n=$(locator_hits "$work" | count)
    if [ "$n" = "0" ]; then
        printf '  %-12s mutant NOT detected  <-- FAIL\n' S_LOCATOR
        FAILS=$((FAILS + 1))
    else
        printf '  %-12s mutant fired at %s\n' S_LOCATOR "$n"
    fi
    rm -rf "$work"
}

case "${1:-}" in
    --fires) fires ;;
    --mutant) mutant ;;
    --all) grade_draft; fires; mutant ;;
    --draft) DRAFT=${2:-$DRAFT}; grade_draft ;;
    "") grade_draft ;;
    *) echo "usage: sh check_ip.sh [--draft DIR | --fires | --mutant | --all]"; exit 2 ;;
esac

if [ "$FAILS" -gt 0 ]; then
    echo "RESULT FAIL ($FAILS)"
    exit 1
fi
if [ "$SKIPPED" -gt 0 ]; then
    echo "RESULT PASS ($SKIPPED read(s) not run: they need material this repository does not publish)"
    exit 0
fi
echo "RESULT PASS"
exit 0
