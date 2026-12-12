#!/bin/sh
# Clause definitions for the philosophy-of-intelligence publication gate.
#
# Four families are graded against every markdown file in the tree under review, and one read is graded
# against every file of any type:
#
#   group A  material the estate does not publish in any form (unit system, instruction set, energy
#            ledger, host topology, device classes, and the private definition wording).
#   group B  material that is public elsewhere and is out of scope for a position-paper repository
#            (device names, prices, vendor parts).
#   trace    contact addresses, locators that point into someone's filing system, and wording that would
#            describe an editorial act rather than the document itself.
#   N        identity and direction clauses specific to this lane: superseded author-name forms, and the
#            words that would invert the ruling of 2026-12-12 about which layer derives from which.
#   locator  the same path shapes as T_HOST, graded over the shell files in this repository too. The
#            instruments are code, and a filing locator written into a script reaches print as plainly
#            as one written into a paragraph.
#
# A draft tree must read zero on every clause in all four families, after verified exemptions. Each
# family is proven able to fire before a zero is accepted: group A against the private corpus, the
# definition clause against a tree known to share its wording, the name clause against the unswept
# source papers, and every clause against the synthetic line in --mutant.
#
# Nothing below this line stores a private location or a private file name. The corpora the emptiness
# reads need are supplied through the environment by whoever runs the gate (see check_ip.sh), and the
# published tree carries neither their paths nor their filenames, because which documents hold the
# definition wording is itself information the estate does not publish.

CLAUSE_A="A_UNITS A_ISA A_LEDGER A_TOPOLOGY A_DEVICE A_DEFINITION"
CLAUSE_B="B_DEVICE B_PRICE B_PART"
CLAUSE_T="T_TRACE T_EMAIL T_HOST"
CLAUSE_N="N_NAME N_DIRECTION"
ALL_CLAUSES="$CLAUSE_A $CLAUSE_B $CLAUSE_T $CLAUSE_N"

# Group A.
RE_UNITS='\b(QB|QAM|QHz|kQHz|MQHz|GQHz)\b'
RE_LEDGER='Sagawa|energy ledger|information-to-energy|kT ?ln ?2 ?per bit'
# The board slot is matched with word boundaries: the scan runs grep -i, so an unbounded M\.2 read the
# digits inside a DOI (10.3389/fnhum.2021.701258) as a host-topology leak.
RE_TOPOLOGY='USB|lattice stick|usb hub|\bM\.2\b|mini.?ATX|SoC host'
RE_DEVICE='Pico Tablet|Student Lattice|Enterprise Lattice'
# A_ISA has no single pattern: it is graded by the two-primitive rule in check_ip.sh, which fires on two
# or more distinct primitive names on one line.

# Group B.
RE_DEVICE_SCOPE='Senton|X1G|Compute Stick|NVMe Lattice Unit'
RE_PRICE='\$ ?[0-9]'
RE_PART='PineTab2|RK3566|LPDDR4|IWR6843ISK|SC7A20|XRU50|RFSoC|LattePanda|A64|Seagate|WD80'

# Trace.
RE_TRACE='withheld|withold|sanitis|private record|not published|unpublished|private tree|private repos|removal list|scrub'
RE_EMAIL='[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}'
# The character classes are bracketed so that this line does not match itself: the locator read scans every
# file in the tree, including this one, and a pattern carrying the literal path it looks for would report
# its own definition as a hit. A bracketed class still matches the unbracketed text in any document. Proven
# by the locator mutant in check_ip.sh. `/[U]sers/` is deliberately absent: the scans run case-insensitively
# and `api.github.com/users/<owner>/repos` is a citation this repository publishes on purpose.
RE_HOST='/[h]ome/|/m[n]t/|/m[e]dia/|/[f]ile:///|[Dd]esktop/'

# Identity and direction.
RE_NAME='\bJesse\b|\bYishai\b|\bBabatunde\b|Aevov Research Foundation'
RE_DIRECTION='precursor|preceded by|built on the physics|built on the condition set|grounded in the physics|the physics came first|derived from the condition set'

# Contact addresses that may appear. Any other address is a hit.
ALLOWED_EMAIL='research@cr8os.com'

# One token per clause, used only by --mutant, never written into the tree under review. The locator
# probe has no token here because any literal spelling of a filing path would trip the read it tests;
# check_ip.sh assembles that line at run time from pieces that do not match on their own.
MUT_A_UNITS='measured in QB and clocked in QHz'
MUT_A_ISA='the kernel runs Step, Fold, Unfold and Stream over the lattice'
MUT_A_LEDGER='the energy ledger closes by Sagawa-Ueda accounting'
MUT_A_TOPOLOGY='a USB stick chained through a hub into an M.2 slot'
MUT_A_DEVICE='the Pico Tablet and the Student Lattice share one board'
MUT_A_DEFINITION='shared span marker, graded by check_spans.sh'
MUT_B_DEVICE='the Senton Tab and the Compute Stick are one class'
MUT_B_PRICE='the unit list at $249 per node'
MUT_B_PART='built on a RK3566 with 4GB LPDDR4'
MUT_T_TRACE='this section was withheld from the private record'
MUT_T_EMAIL='write to someone@example.org for the specification'
MUT_T_HOST='see the folder under /ho''me/ the operator named for the source'
MUT_N_NAME='the author is Babatunde Jesse Afolabi of the Aevov Research Foundation'
MUT_N_DIRECTION='the physics of intelligence is the precursor to this philosophy'
