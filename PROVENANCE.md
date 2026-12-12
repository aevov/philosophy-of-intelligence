# Provenance

This file records where the content of this repository came from, what was changed when it was published here,
which checks were run, and which defects were found in the older records. It is a dated record of an editorial
act, written so a later reviewer can re-run every read in it.

## 1. The source of the seven papers

The papers in `papers/` are restatements of documents already published by the author in
[`aevov/afolabi-unified-framework`](https://github.com/aevov/afolabi-unified-framework), branch `master`,
directory `papers/`. The source is public, so the derivation can be checked rather than taken on trust. The
table gives the byte count and SHA-256 of each source file as fetched from
`https://raw.githubusercontent.com/aevov/afolabi-unified-framework/master/papers/<dir>/paper.md` on
2026-12-12T04:13Z, and the same values for the restated copy published here.

| Paper | Source bytes | Source SHA-256 | Restated bytes | Restated SHA-256 |
| --- | --- | --- | --- | --- |
| `papers/01_quantum_substrate_fallacy/paper.md` | 11911 | `d7cc506fc4237d4c78946b4403f9bab21cd415a1e7e4ff974aff53635d8cbf75` | 12922 | `9315c80831d1d660d7c3e8fdea9a098aba024a1ca42fc1f0a9d745a717ba6257` |
| `papers/02_distributed_coherence/paper.md` | 11839 | `4c8453cb1fc292feba61046df05a2201960018413a538e65aa35fd7a7ca4c4bb` | 12895 | `b39f903ad3495b08c0b81d22370b1459dd65e0fe51fe3080ab950172def5c74a` |
| `papers/03_beyond_dilution_refrigerator/paper.md` | 7857 | `83612cb59d259de1fd894f713ff2d4218dd8b2bf2646b1de12e41ef23aabb777` | 8724 | `a6a1ad100588af818e90e5ba7cdefa7cc3586f77b65a4c147c4e27118184b99f` |
| `papers/04_information_first_physics/paper.md` | 11058 | `372a722f81d06a372c79dc62b6fc0560a70c3a5f91ac69e16caed6eb388737ba` | 12051 | `c5933bb3f318beeeccc775c91500e2272c4762cce9a40a4a5bad0f512932de6d` |
| `papers/05_observer_hardware_equivalence/paper.md` | 12475 | `2806ae9febafb72560c3cfd2dd65e9276ef9ad2cbf05fba97780c78126134364` | 13449 | `fc3f0c12e8727661885a9e7ba4a555ff9c306e8932050a14c8701a38489f674f` |
| `papers/06_atemporal_indexing/paper.md` | 4916 | `1adc0178b40a19719e46349b1385844c905eda3b1dfbc5c7b09ac931ce1c7b25` | 6067 | `5e86a538905a4a9aaa5fae8c7510dd2d11f20efc8d814493ac8063b107d4b20f` |
| `papers/07_spatial_phase_shifting/paper.md` | 4393 | `8ef5e33664497cf4663c8570acaefb53fea5b264ac7e48a17213a6c060b353d7` | 5291 | `5906d8bf4b80ada0a69e64258b91666ba87be91170cc6c417ff3d6d1cab421ff` |

`tools/diff-source.sh` re-fetches these seven URLs, checks them against the digests above, and then grades the
difference between each source and the copy published here. A run on 2026-12-12 printed seven `ok` rows and
`RESULT PASS`, both against the live branch and against the local working copy the restatement was made from.

## 2. What the restatement changed

Seven field families were rewritten. Nothing else in any paper was altered: section headings, argument text,
tables, mathematics and the body of each reference list are carried through from the source byte for byte, which
is what `tools/diff-source.sh` grades.

| Field | Papers | Source form, described | Published here |
| --- | --- | --- | --- |
| Byline | 01, 02, 03, 04, 05 | An individual author line using a given-name form superseded by the identity ruling of 2026-11-19 | `**Author**: Babatope Afolabi` |
| Byline | 06, 07 | An institutional line naming a research foundation rather than the author | `**Author**: Babatope Afolabi` |
| Affiliation | 01, 02, 04, 05 | One entity name plus a research-division qualifier | `Aevov Technologies · cr8OS Foundation · WPWakanda LLC d/b/a Aevov Corporation` |
| Correspondence | 01, 02, 04, 05 | A personal mailbox on a domain the estate no longer uses for research contact | `research@cr8os.com` |
| Author bio footer | 03 | A one-line biography naming the superseded given-name form | A line naming the author and the publishing entity |
| Copyright footer | 06, 07 | The research-foundation name | `*© 2026 cr8OS Foundation · Aevov Technologies*` |
| Status line | all 7 | A draft label only | `Position paper — argued, not measured (draft v0.1 text restated for publication 2026-12-12)`, with the original label kept directly beneath it as `**Draft status**` so the earlier state remains visible |
| In-text citation initials | 06 (2 lines), 07 (1 line) | `Afolabi, J. (2026)` | `Afolabi, B. (2026)` |

The superseded forms are described rather than reproduced, so this repository does not itself carry a name the
author has ruled out. Section 5 gives the path and line of every occurrence in the older records.

Line counts moved as follows, where `wc -l` is the reading command and the difference is the appended lineage
note plus the preserved draft-status line:

| Paper | Source lines | Restated lines | Lines removed | Lines added |
| --- | --- | --- | --- | --- |
| 01 | 179 | 188 | 4 | 13 |
| 02 | 202 | 211 | 4 | 13 |
| 03 | 144 | 153 | 3 | 12 |
| 04 | 214 | 223 | 4 | 13 |
| 05 | 238 | 247 | 4 | 13 |
| 06 | 79 | 88 | 5 | 14 |
| 07 | 76 | 85 | 4 | 13 |

Every added line is either a replacement field value, the `**Draft status**` line, or part of the
`## Lineage note, 2026-12-12` section appended at the end of the paper. Each lineage note states the direction of
derivation once and then says, for that paper specifically, what the condition set adds or constrains; the
summary of those seven notes is [LINEAGE.md](LINEAGE.md) §3.

## 3. What is original to this repository

These files were written on 2026-12-12 for this repository and are not restatements of anything:

- [README.md](README.md) — the index, the position stated in five sentences, the status labels, the scope
  statement.
- [LINEAGE.md](LINEAGE.md) — the ruling of 2026-12-12 about the direction of derivation, the four rungs, the
  per-paper condition map, and the dated-anchor table.
- [ATTRIBUTION.md](ATTRIBUTION.md) — what is claimed and what is not, the Ifá section with its scholarship, the
  other roots the papers actually touch, and the Leibniz non-descent statement.
- [PRIOR_ART.md](PRIOR_ART.md) — the dated neighbour table, the collision rows, the items not located, and the
  query strings used to produce them.
- [PROVENANCE.md](PROVENANCE.md) — this file.
- `tools/diff-source.sh`, `gate/clauses.sh`, `gate/check_ip.sh`, `gate/check_spans.sh`, `gate/check_gate.sh`,
  `gate/exemptions.tsv` — the instruments.

The prior-art rows were verified through the public APIs named in the rows themselves on 2026-12-11 and
2026-12-12. Records that were located but not opened are marked as such in that file, and the items that could
not be found at all are listed in its §7 rather than argued about.

Every outbound link in this repository was resolved before publication: 41 distinct targets. All returned 2xx
or 3xx except four that answered 403 to an unauthenticated request and were confirmed registered through
`api.crossref.org/works/<doi>` (10.1037/h0037149, 10.1073/pnas.86.5.1698, 10.1111/1467-9973.00221,
10.1162/afar.a.20), and one that was not live at the time of the read: the link to
`huggingface.co/spaces/wpwakanda/philosophy-of-intelligence` in [README.md](README.md) §6, the Space built from
this tree, named here so a reader who reaches it first knows why it does not resolve.

One row was wrong on the first draft and is corrected here rather than quietly: the Landauer 1991 citation
carried DOI `10.1063/1.1881299`, which no resolver holds; the registered identifier for *Information is
Physical*, Physics Today 44(5):23–29, is `10.1063/1.881299`, read from Crossref on 2026-12-12, and that is what
[PRIOR_ART.md](PRIOR_ART.md) §3 now prints.

## 4. The publication gate

`gate/check_ip.sh` grades every markdown file in the tree against fourteen clauses in four families, and
grades every file of any extension against one further read. `gate/clauses.sh` carries the patterns and the
reason each family exists:

| Family | Clauses | Requirement on this tree |
| --- | --- | --- |
| Group A | `A_UNITS`, `A_ISA`, `A_LEDGER`, `A_TOPOLOGY`, `A_DEVICE`, `A_DEFINITION` | zero. These protect the estate's unit system, instruction set, energy accounting, host topology, device classes and the definition wording held outside this repository. |
| Group B | `B_DEVICE`, `B_PRICE`, `B_PART` | zero. Public elsewhere, out of scope for a position-paper repository. |
| Trace | `T_TRACE`, `T_EMAIL`, `T_HOST` | zero. No editorial vocabulary, no contact address other than research@cr8os.com, and no locator pointing into a personal filing system. |
| Identity and direction | `N_NAME`, `N_DIRECTION` | zero. No superseded author-name form, and no sentence stating that the condition set precedes the philosophy. |
| Locator | `S_LOCATOR` | zero, over every file. `T_HOST` reads markdown only, and the instruments published here are shell scripts, so the same path shapes are graded against the code as well. |

Summarised from `sh gate/check_ip.sh --all` on 2026-12-12T04:22Z, over the twelve markdown files and the
eighteen files in total. Each number below is a value the console printed; the section labels are the ones the
script prints.

```
group A  A_UNITS 0   A_ISA 0   A_LEDGER 0   A_TOPOLOGY 0   A_DEVICE 0   A_DEFINITION 0 shared spans
group B  B_DEVICE 0   B_PRICE 0 (raw 1 exempted 1)   B_PART 0
trace    T_TRACE 0   T_EMAIL 0   T_HOST 0
identity N_NAME 0    N_DIRECTION 0 (raw 4 exempted 4)
locator  S_LOCATOR 0 (every file, any extension)
fires    A_UNITS corpus=141  A_ISA corpus=130  A_LEDGER corpus=7  A_TOPOLOGY corpus=607
         A_DEVICE corpus=53  B_DEVICE corpus=502  B_PRICE corpus=651  B_PART corpus=206
         T_TRACE corpus=6  T_HOST corpus=3  T_EMAIL corpus=1  S_LOCATOR corpus=3
         A_DEFINITION witness shared spans = 10482   N_NAME unswept source papers = 15
mutant   13 clause lines and the locator line fired on their own synthetic text
RESULT PASS
```

`A_DEFINITION` is the one clause with no synthetic line: it is graded by counting shared 8-word spans against
the protected corpus in `gate/check_spans.sh`, and its supporting read is the count the same script returns
against a tree known to carry that wording, which is 10482.

The corpus the span read and the group A and B counts need is not in this repository, and neither is its
location or the names of the files inside it: which documents hold the protected wording is part of what the
clause exists to protect. Those inputs come from the environment (`PRIV`, `PRIV_DOCS`, `WITNESS`, `SRC`, or a
`GATE_ENV` file that assigns them). A run in a fresh clone, without them, grades the clause families, the
exemption table, the locator read and every synthetic line, and prints
`RESULT PASS (7 read(s) not run: they need material this repository does not publish)` — the skipped reads are
named rather than counted as zeroes, which is the difference between a pass a reviewer can use and a pass that
reports nothing. On the host that holds the material, the run above is reproduced with `GATE_ENV` set.

Five exemptions are recorded in `gate/exemptions.tsv`, each naming the clause, the file, the line number and the
literal text it covers: four `N_DIRECTION` rows for the sentences that state the prohibition
([LINEAGE.md](LINEAGE.md) lines 13 and 17, [README.md](README.md) lines 23 and 66), and one `B_PRICE` row for the
math span at `papers/07_spatial_phase_shifting/paper.md:37`, which is LaTeX math marking a velocity as a fraction
of light speed inside a sentence measured in joules. An exemption applies only while its literal is still on the
line it names; `gate/check_gate.sh` proves that by editing the exempted line in a copy and requiring the gate to
fail, which it does.

`gate/check_gate.sh` runs seven controls against a copy of the published tree. All seven defeated the gate
(exit status 1) on the run above: a fresh inverted-derivation sentence, a stale exemption, a unit-system token, a
non-allowed contact address, a superseded name form, a real price line, and a filing locator written into a shell
file. The gate's own pass condition is `RESULT PASS` with exit status 0.

Four notes on the instruments, because each was found by a read disagreeing with the prose:

- `A_TOPOLOGY` matched a DOI on its first run. The scan is case-insensitive, so an unbounded `M\.2` read the
  digits of `10.3389/fnhum.2021.701258` as a board-slot mention. The pattern is now word-bounded.
- `A_UNITS` reported zero on both the protected corpus and its own synthetic line, which is the shape of a clause
  that cannot fire. `/bin/sh` on this host is dash, and dash's `echo` converted the `\b` sequences in the pattern
  into backspace characters before `grep` saw them. `clause_re()` now uses `printf '%s\n'`.
- The instruments as first written carried the protected corpus's location and three of its filenames as default
  values, and the pattern that detects such a location contained the literal path it detects. Those drafts read
  four locator lines and nine filename lines in the gate directory, which is why `S_LOCATOR` exists and why the
  defaults were removed rather than exempted. The published `RE_HOST` is written with bracketed classes
  (`/[h]ome/`) so it matches a path in a document without matching its own definition line, and the synthetic
  locator line is assembled at run time for the same reason.
- `/[U]sers/` was in that pattern for one run and is now absent: the scans are case-insensitive, so it read the
  published GitHub API citation `api.github.com/users/aevov/repos` as a macOS home directory. The row is kept in
  this file because a reviewer who diffs the patterns will otherwise see a locator shape missing from it.

## 5. Defects found in the older records

These are recorded with their locations so a reviewer can open each one. The strings are described rather than
reproduced here, because publishing them in a new repository would give the wrong form a fresh anchor.

| Ref | Where | What it is | Treatment |
| --- | --- | --- | --- |
| P-1 | `aevov/afolabi-unified-framework`, `papers/01/paper.md:4`, `02:4`, `03:4`, `04:4`, `05:4`, `06:3`, `07:3` | Byline fields carrying the pre-2026-11-19 author forms; papers 03 and 06, 07 also carry the bio and copyright variants at `03:144`, `06:79`, `07:76`, and correspondence addresses at `01:179`, `02:198`, `04:212`, `05:234` | The corrected forms are what this repository publishes. Changing the upstream files is an ordinary edit in a repository the owner holds, and a dated patch is proposed rather than applied here, so that the restatement and the originals move in one review. |
| P-2 | `aevov/afolabi-unified-framework`, `CANONICAL_LINKS.md:50` and `:58` | Two BibTeX `author` fields carrying the superseded three-part given-name form | Correct to `Afolabi, Babatope`, which is what the ORCID record and the Zenodo metadata carry. |
| P-3 | `CANONICAL_LINKS.md:97` | An author row in the same file's identity table, same form | Same correction, same commit. |
| P-4 | `CANONICAL_LINKS.md:109` | A personal mailbox listed as the general/founder contact; the estate's published contact is research@cr8os.com | Owner's call on which address to publish; this repository uses only research@cr8os.com. |
| P-5 | `CANONICAL_LINKS.md:130` | A `PENDING` action item instructing that the given name be changed *to* the superseded variant, naming Zenodo record 18913463 as the target. That direction contradicts the identity ruling of 2026-11-19, and the Zenodo record it names already reads `Afolabi, Babatope` | The action item should be withdrawn or reversed. Not done here: it would change a published instruction row that other lanes may be reading. |
| P-6 | Zenodo record [10.5281/zenodo.19226112](https://doi.org/10.5281/zenodo.19226112) | The deposit's creator field carries the superseded three-part form, while the four sibling deposits read `Afolabi, Babatope` | A published Zenodo version cannot be edited in place; the fix is a new deposit version with corrected metadata plus a dated erratum note. Owner action. |
| P-7 | Commit metadata on the estate's published repositories, read on 2026-12-12 through `api.github.com/repos/aevov/<repo>/commits` for eight repositories | Five of the eight carry a three-part given-name form in the commit `author` field, and all eight carry a mailbox on a domain the papers no longer list, because the host's git identity is set that way for every lane. Three (`quantum-web-standards`, `quantum-internet`, `qns-specification`) already carry the ruled two-part name, so the correction has precedent inside the estate. This is the same defect class as P-1, in a place the clause gate cannot see: it grades file contents, not git objects | The name is corrected going forward: the commits in this repository set a repository-local `user.name` to the ruled two-part form, which is what the three repositories named above did. The mailbox is not changed, because it is what links a commit to the publishing account. Repairing the five published histories would move every commit hash that a Space page, a Hub card or a Zenodo record already cites, so it is the owner's call and is not taken here. |

The four sibling Zenodo deposits read `Afolabi, Babatope` as of the API reads on 2026-12-12 listed in
[LINEAGE.md](LINEAGE.md) §4, and the ORCID record
[0009-0002-9146-2587](https://orcid.org/0009-0002-9146-2587) carries given name `Babatope`, family name
`Afolabi`, and no other-names entry, so the two-part form is the citation-safe one and is used throughout here.

## 6. Re-running the checks

```bash
# The clause gate, its supporting counts and its controls. Run without GATE_ENV this reports the reads that
# need the protected material as not run; §4 explains which those are.
sh gate/check_ip.sh --all
sh gate/check_gate.sh

# The same two runs with the material present, from a machine that holds it:
# GATE_ENV must point at a file assigning PRIV, PRIV_DOCS, WITNESS and SRC.
GATE_ENV=/path/to/gate.env sh gate/check_ip.sh --all
GATE_ENV=/path/to/gate.env sh gate/check_gate.sh

# The derivation claim: re-fetches the seven sources and proves only declared fields moved.
sh tools/diff-source.sh

# The source digests in §1, read independently of this repository.
curl -s https://raw.githubusercontent.com/aevov/afolabi-unified-framework/master/papers/01_quantum_substrate_fallacy/paper.md \
  | sha256sum

# A prior-art row, for example the phrase collision §6 of PRIOR_ART.md depends on.
curl -s "https://api.github.com/search/repositories?q=philosophy+of+intelligence+in:name" | grep -m1 total_count
curl -s "https://export.arxiv.org/api/query?id_list=1606.08109" | grep -m1 "<title>"
```

## 7. Anchor rule for later edits

Nothing outside this repository cited these files when they were first published on 2026-12-12, so no external
line anchor depends on their current numbering. The Space pages generated from them do cite file and line, and
they are rebuilt from this tree by that Space's generator rather than edited separately. From now on, a change
to a file cited by a published page is landed as an append wherever the citation is a line range, and the digest
of the cited prefix is re-read before the commit. The same discipline is applied in
[`aevov/quantum-lattice-cryptography`](https://github.com/aevov/quantum-lattice-cryptography/blob/main/PROVENANCE.md),
under its `Publication note, 2026-12-12` heading, where two `head -n … | sha256sum` prefix reads are recorded
before and after the append so a later reviewer can see that nothing above the anchor moved.
