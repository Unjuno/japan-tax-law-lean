# Adversarial review — 国税不服審判所組織規則 art.1 `NORM|a112...`

Target: `NORM|a11280c637a5ae6f1fc4d92f686be23e45f97cdb3ab9664aca6828809dedc5a3`.
Modules: `JapanTaxLaw/NationalTaxAppealsBranchDirectory{,Spec,Tests}.lean`.
Source law `345M50000040017`, revision `345M50000040017_20260710_508M60000040048`, article 1.
Raw `data/raw/345M50000040017_20260710_508M60000040048.law.json`, SHA-256 `6b4d77c1f3a0d232fe64d6a171e0b30dcaac7edde25c0d910227f559c2a4b221`.
Exact source path `LawBody[2]/MainProvision/MainProvision[0]/Article:1/Article#1/Paragraph#1/ParagraphSentence/Sentence#1`.
Appended table `LawBody/AppdxTable[0]/TableStruct/Table`, per-cell JSON `data/NATIONAL_TAX_APPEALS_BRANCH_DIRECTORY_APPENDED_TABLE_CELLS.json`.

## H — falsifiable hypotheses
1. `directoryIsAppendedTable directory appendedTable` is true iff `directory = appendedTable`.
2. `appendedTableSource = "別表"`.
3. Exact name/location/jurisdiction strings for all 12 table rows (11 branches plus Okinawa office) are transcribed in implementation and independently repeated in spec; the Lean theorem compares the tuple lists.

## T — reproducible checks actually run
- `lake build JapanTaxLaw.NationalTaxAppealsBranchDirectoryTests` passed locally after transcription change.
- `python scripts/ci/source_audit_national_tax_appeals_branch_directory.py` and its unittest passed locally; 40/40 table cells match pinned raw source.
- `git diff --check` passed.
- CI for this new revision has not yet run.
- `python scripts/ci/transcription_audit.py`.
- `python scripts/ci/generate_umbrella.py` + `--check`.
- `python scripts/ci/check_no_sorry.py`.
- `#print axioms`; no `sorryAx`, `Classical.choice`, `propext`, `Quot.sound`, unexplained axioms.
- Appended table cells independently extracted to JSON with exact row/column source paths.

## D — verdict
**PROVED_SCOPE**, not `FULLY_VERIFIED`, not legal correctness. No §5 completion claim. Human legal review pending.

## C — competing interpretations examined
- Condition equality vs concrete table entries: this model proves equality only; concrete branch rows are retained as source JSON, not claimed as separately proved Lean table cells.
- Appended table vs article body: `appendedTableSource="別表"` is kept separate; no table replacement invented.
- `支部` vs `国税不服審判所沖縄事務所` appended row: no claim that every appended-table row is a `支部`; source transcription retained.

## U — residual uncertainty
- Table transcription is checked against pinned raw source; human legal review remains pending.
- Human legal review 0 recorded; appended table source fidelity is not legal correctness.
- No merge, no REST/GraphQL-green CI, no scoped attestation, no post-merge regeneration/re-measurement at time of writing.
