# Independent adversarial review — 相続税法 art.48の2(7) DELEGATION

Unit: `NORM|c4f87f3069e0b3986f99376c992c3024ff63ce9bba02177b41dd4671b8b17fdc`
Law: `325AC0000000073` (相続税法), Act. Pinned raw SHA-256 `c01bb9be910ce849c82e26f1dd5d262ddf5bb55a1bf042512451460f275043a7`.

Verbatim source text (injected programmatically from `build/task_queue.json` by `normative_id`, not hand-typed): 「前各項に定めるもののほか、特定物納に関し必要な事項は、政令で定める。」

## Verdict: NO FINDINGS

All 15 mandated checks were reproduced independently against authoritative sources. The two units are transcription-faithful, axiom-free, and honestly scoped. No completion claim is made; legal review remains `LEGAL_REVIEW_PENDING`.

## Reproduced checks

1. **Raw SHA-256** — `data/raw/325AC0000000073_20260401_506AC0000000008.law.json` hashes to `c01bb9be910ce849c82e26f1dd5d262ddf5bb55a1bf042512451460f275043a7`: MATCH.
2. **Needle uniqueness / exact path** — reproducing the queue's tag walk (`scripts/ci/task_queue.py:iter_articles` + `scripts/ci/normative_core.py:decompose_article`), the needle occurs exactly **1** time across all decomposed units, at `LawBody[3]/MainProvision/MainProvision[5]/Article:48_2/Article#48_2/Paragraph#7/ParagraphSentence/Sentence#1` only; `text == needle`, `ordinal == 0`, `kind == DELEGATION`.
3. **source_path in impl/doc** — exact string count 1 in `JapanTaxLaw/InheritanceTaxArt48_2SpecifiedGoodsMattersDelegation.lean` (line 14) and 1 in `docs/UNIT_InheritanceTaxArt48_2SpecifiedGoodsMattersDelegation.md` (line 9).
4. **INVENTORY law identity** — `data/INVENTORY.json` law `325AC0000000073`: `official_title` = 相続税法, `law_type` = `Act`, `selection_status` = `current_enforced`, `raw_snapshot.source_file` = the pinned raw file above.
5. **Queue metadata** — `kind = DELEGATION`, `unhandled_conditions = []`, `dependencies = []` (both units).
6. **Fidelity** — only the Bool cabinet-order designation gate is modelled (`inScope : Bool -> Bool`); no cabinet-order rule content is invented; `NOT MODELLED` is documented in the impl header (lines 26-27) and the unit doc (line 28). Needle codepoints verified byte-exact in every string (see check 7).
7. **Needle verbatim / no near-miss** — exact needle count 1 in impl (line 17), tests (line 3), unit doc (line 7), and this review doc. The only lines containing `政令で定める` in these files are the exact needle (no variant such as a changed subject or object).
8. **Audit** — `scripts/ci/transcription_audit.py:checks()` yields **874** checks; our two check names are unique (neither appears among the 32 pre-existing duplicate names); each uses the whole-law `file` locator with law `325AC0000000073`; each `\u...` literal decodes exactly to the needle above. Running the script: `transcription audit: 874/874 checks passed`, including the `art.46(12)` and `art.48-2(7)` PASS lines.
9. **Imports wired once** — `JapanTaxLaw.lean` lines 1357-1362 contain exactly one import each of the impl, Spec, and Tests modules; each module imports its predecessor exactly once.
10. **No placeholders / simp in proofs** — impl proofs are `:= rfl`; spec proof is `cases b <;> rfl`; tests are theorem applications. `sorry`/`admit`/`axiom`/`Classical.choice`/`simp` occur only in prose comments, never in a proof body.
11. **#print axioms (all six theorems)** — `_axioms_probe.lean` in the parent directory, run with `set PATH=C:\Users\user\.elan\bin;%PATH% && lake env lean ..\_axioms_probe.lean` from the repo root: every one of `designated_in_scope`, `undesignated_out_of_scope`, `spec_agreement` for both namespaces reported `does not depend on any axioms`.
12. **Independent spec** — `SpecInScope : Bool -> Prop` (`b = true`) is representationally distinct from the Bool identity gate `inScope : Bool -> Bool`; `spec_agreement (b) : inScope b = true ↔ SpecInScope b` is proved by cases (`cases b <;> rfl`).
13. **Full build** — `lake build`: `Build completed successfully (3025 jobs)`.
14. **No dependencies / cross-law constant** — queue `dependencies = []`; the six Lean modules define only `inScope`, `SpecInScope` and the three theorems per unit, with no cross-law constant (the imported `JapanTaxLaw.TaxFinance` contains no law-id literals). Cabinet-order content and legal correctness are `NOT MODELLED`.
15. **Legal review** — queue `legal_review = LEGAL_REVIEW_PENDING`, `completion_claim = false`; no completion claim appears in the impl, spec, tests, unit doc, or this review.

## Non-blocking observations (pre-existing, outside the assigned files)

- `docs/UNIT_InheritanceTaxArt48_2SpecifiedGoodsMattersDelegation.md` line 34 links the adversarial doc in all-uppercase (`ADVERSARIAL_INHERITANCETAX48_2WITHDRAWALMATTERSDELEGATION.md` / `...SPECIFIEDGOODSMATTERSDELEGATION.md`) while the on-disk file is mixed-case. It resolves on this case-insensitive Windows workspace but would be a broken link on case-sensitive CI. Not a defect in this unit; the unit doc is not an assigned file for this review.
- `scripts/ci/transcription_audit.py` contains 32 pre-existing duplicate check *names* globally (e.g. `BusinessTaxCollectionCostRate5.lean ...`). Neither of this review's two names is duplicated, and the audit still passes 874/874.

