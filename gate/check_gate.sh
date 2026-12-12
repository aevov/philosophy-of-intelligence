#!/bin/sh
# Controls for the publication gate: prove that check_ip.sh fails when the text it grades fails.
#
# A clean zero is not evidence on its own. Each control below copies the graded tree, introduces one
# defect of a specific kind, and requires the gate's exit status to move from PASS to FAIL. A control
# that leaves the gate passing is a hole in the gate, so this script exits nonzero when any control is
# not defeated. The exemption table is under test here as much as the patterns are: a blanket exemption
# would let controls C1 and C2 through.
#
# usage: sh check_gate.sh
set -u
HERE=$(cd "$(dirname "$0")" && pwd)
REPO=${REPO:-"$HERE/.."}
TMP=$(mktemp -d "${TMPDIR:-/tmp}/pilos-ctl-XXXXXX") || { echo "mktemp failed" >&2; exit 1; }
FAILS=0

grade() { # tree -> prints the gate's exit status, keeps its output
    sh "$HERE/check_ip.sh" --draft "$1" > "$TMP/console" 2>&1
    echo $?
}

fresh() {
    rm -rf "$TMP/work"
    mkdir -p "$TMP/work"
    cp -a "$REPO/." "$TMP/work/"
}

if [ ! -d "$REPO" ]; then echo "no tree at $REPO"; exit 1; fi

fresh
base=$(grade "$TMP/work")
if [ "$base" != 0 ]; then
    echo "  BASE        graded tree did not pass  <-- FAIL"
    sed -n '1,40p' "$TMP/console"
    FAILS=$((FAILS + 1))
else
    echo "  BASE        graded tree passes as published"
fi

# C1: one inverted-derivation sentence in a file that no exemption row names.
fresh
printf '# Control\n\nThe condition set is the precursor of this philosophy, and the physics came first.\n' \
    > "$TMP/work/zz-control-direction.md"
rc=$(grade "$TMP/work")
if [ "$rc" != 0 ]; then echo "  C1 N_DIRECTION violation  -> gate FAILED  (rc $rc)"; else
    echo "  C1 N_DIRECTION violation  -> gate PASSED  <-- FAIL: clause or exemption is blanket"; FAILS=$((FAILS + 1)); fi

# C2: change the text an exemption covers without deleting the exemption row. The row must then be
# reported as not matching, because an exemption that survives its own case is a hole.
fresh
sed -i '37s/\$0\.9c\$/0.9 c/' "$TMP/work/papers/07_spatial_phase_shifting/paper.md"
rc=$(grade "$TMP/work")
if [ "$rc" != 0 ] && grep -q 'STALE\|MISSING' "$TMP/console"; then
    echo "  C2 stale B_PRICE exemption -> gate FAILED and row reported  (rc $rc)"
else
    echo "  C2 stale B_PRICE exemption -> rc $rc, no stale row reported  <-- FAIL"; FAILS=$((FAILS + 1))
fi

# C3: a private unit-system token, which no exemption names and which the graded tree does not carry.
fresh
printf '# Control\n\nThe node clocks at 100 kQHz and stores 8 QB.\n' > "$TMP/work/zz-control-units.md"
rc=$(grade "$TMP/work")
if [ "$rc" != 0 ]; then echo "  C3 A_UNITS violation        -> gate FAILED  (rc $rc)"; else
    echo "  C3 A_UNITS violation        -> gate PASSED  <-- FAIL"; FAILS=$((FAILS + 1)); fi

# C4: a contact address other than the one the lane allows.
fresh
printf '# Control\n\nWrite to someone@example.org for the specification.\n' > "$TMP/work/zz-control-email.md"
rc=$(grade "$TMP/work")
if [ "$rc" != 0 ]; then echo "  C4 T_EMAIL non-allowed      -> gate FAILED  (rc $rc)"; else
    echo "  C4 T_EMAIL non-allowed      -> gate PASSED  <-- FAIL"; FAILS=$((FAILS + 1)); fi

# C5: a superseded name form reaching print, which is the failure the restatement exists to prevent.
fresh
printf '# Control\n\nAuthor: Babatope Jesse Afolabi of the Aevov Research Foundation.\n' \
    > "$TMP/work/zz-control-name.md"
rc=$(grade "$TMP/work")
if [ "$rc" != 0 ]; then echo "  C5 N_NAME violation           -> gate FAILED  (rc $rc)"; else
    echo "  C5 N_NAME violation         -> gate PASSED  <-- FAIL"; FAILS=$((FAILS + 1)); fi

# C6: a real price line, to show C2's exemption does not cover currency anywhere else.
fresh
printf '# Control\n\nThe instrument tier is priced at $249 per node.\n' > "$TMP/work/zz-control-price.md"
rc=$(grade "$TMP/work")
if [ "$rc" != 0 ]; then echo "  C6 B_PRICE real figure        -> gate FAILED  (rc $rc)"; else
    echo "  C6 B_PRICE real figure      -> gate PASSED  <-- FAIL"; FAILS=$((FAILS + 1)); fi

# C7: a filing locator written into a shell file rather than into markdown, which the clause families do
# not read. The path is assembled from two halves so that this script does not contain the string the
# locator read looks for, which would make the published gate report itself on every run.
fresh
loc=$(printf '%s%s%s' 'source tree at ' '/ho''me/' '/operator/private-docs')
printf '\n# %s\n' "$loc" >> "$TMP/work/tools/diff-source.sh"
rc=$(grade "$TMP/work")
if [ "$rc" != 0 ] && grep -q 'S_LOCATOR' "$TMP/console"; then
    echo "  C7 locator in a shell file      -> gate FAILED and read named   (rc $rc)"
else
    echo "  C7 locator in a shell file      -> rc $rc, locator read did not report it  <-- FAIL"
    FAILS=$((FAILS + 1))
fi

rm -rf "$TMP"
if [ "$FAILS" -gt 0 ]; then
    echo "RESULT FAIL ($FAILS)"
    exit 1
fi
echo "RESULT PASS (7 controls defeated the gate)"
exit 0
