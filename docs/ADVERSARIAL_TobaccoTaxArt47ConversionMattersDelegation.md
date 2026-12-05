# Independent adversarial review - たばこ税法 art.47(5) (supplementary provision) DELEGATION

Unit: NORM|a6e2e678a51d6f0b1012f41e83f1f6cb440f569db34cedf5d6a573d37feb5ae5
Verbatim source text (copied programmatically from `build/task_queue.json` by normative_id, not hand-typed): 「前各項に定めるもののほか、これらの規定に規定する製造たばこの本数の換算方法について必要な事項は、政令で定める。」
Exact source path: `LawBody[17]/SupplProvision/SupplProvision[3]/Article:47/Article#47/Paragraph#5/ParagraphSentence/Sentence#1`

## Verdict: FINDINGS

1 concrete defect (F1, comment-only; does not affect the audit run). All other mandated checks pass. Evidence flag not updated by this review (see Evidence status).

### F1 - Wrong-law claim in transcription-audit comment

- `scripts/ci/transcription_audit.py` line 5714: the comment above this check names `石油石炭税法` (law 353AC0000000025 per `data/INVENTORY.json`) while giving law 359AC0000000072.
- The check itself is correct: name `tobacco tax law art.47(5) manufactured-tobacco count conversion matters delegation - TobaccoTaxArt47ConversionMattersDelegation.lean`, law_id 359AC0000000072, whole-law (`"file"`) locator, needle literal decodes codepoint-identical to the queue text. The run passes (below). Fix for integrator: correct the comment's law name to `たばこ税法`. No wrong-law claim found in the Lean modules or UNIT doc (both name 359AC0000000072 / たばこ税法 / Act).

## Evidence status (confirmed, not fixed here)

- `data/verification_evidence.json` for this unit: `adversarial_review` still ends `ADVERSARIAL_VERDICT_PLACEHOLDER`. Confirmed honestly; this document does not update evidence JSON (out of scope for this review task).
- File hashes in evidence match LF-normalized bytes of all six Lean files for the pair of units (working-tree CRLF bytes differ; LF/git-blob normalization reproduces every claimed sha256). No defect there.

## Mandated checks

1. Raw SHA-256: PASS - `data/raw/359AC0000000072_20260525_506AC0000000052.law.json` hashes to 6079422da9d83bb97d68e5fd824b92563d7a0e183cabdf88fc0d9e0cd241e2cd.
2. Needle unique at exact path: PASS - needle occurs exactly once as a Sentence text in the whole pinned law; tag walk LawBody child[17]=SupplProvision (2018 amendment); its child[3]=Article Num=47; Paragraph Num=5; ParagraphSentence/Sentence Num=1 yields exactly the needle (Sentence Num=1). Cabinet-order prescription (`by cabinet order`) is in the needle text.
3. Source path in impl/doc: PASS - exact `source_path` string in `JapanTaxLaw/TobaccoTaxArt47ConversionMattersDelegation.lean` line 14 and in `docs/UNIT_TobaccoTaxArt47ConversionMattersDelegation.md`.
4. INVENTORY identity: PASS - 359AC0000000072, たばこ税法, Act (queue `law_title` agrees).
5. Kind/deps: PASS - queue `kind`/`norm_type`=DELEGATION, `unhandled_conditions=[]`, `dependencies=[]`.
- Observation (not counted as defect): queue `kinds=['DELEGATION', 'REFERENCE']` (singular `kind`/`norm_type` = DELEGATION); the secondary REFERENCE aspect of "these provisions" is not separately modelled, consistent with the DELEGATION-only slice as framed. The unit sits in a supplementary provision (heated-tobacco transitional Art.47), pinned by the exact path below; that context is not modelled.

6. Fidelity: PASS - no invented content in model; English is labelled descriptive only; cabinet-order content and legal correctness NOT MODELLED; needle codepoints identical in queue, raw source, impl, tests, UNIT doc (no near-miss found).
7. Needle presence: PASS - verbatim in `「」` in impl (x1), Tests (x1), UNIT doc (x1), and this doc.
8. Audit: PASS with F1 - literal decodes to needle; this check name occurs once; locator `"file"` (whole-law); total==881; run result `transcription audit: 881/881 checks passed`.
9. Imports: PASS - umbrella `JapanTaxLaw.lean` has each of Impl/Spec/Tests import exactly once; each Lean file has a single import line.
10. Forbidden tokens: PASS - `sorry`/`admit`/`simp`/`propext`/`decide`/`Classical.choice` occur only in comments stating their absence; proof bodies are `rfl` and `cases ... <;> rfl` only.
11. Axioms: PASS - probe in parent dir (`lake env lean` on a probe importing both Specs) shows all six theorems (both units x designated/undesignated/spec_agreement) `does not depend on any axioms`.
12. Independent spec: PASS (scope as framed) - `SpecInScope` is Prop equality (`b = true`), representationally distinct from Bool identity; agreement by `cases`. Semantic content beyond the designation gate is NOT MODELLED, as stated.
13. Full build: PASS - `lake build` completed successfully (3133 jobs).
14. No cross-law constant: PASS - `dependencies=[]`; impl introduces only the Bool designation gate (`inScope`), no numeric/cross-law constant; content/legal correctness NOT MODELLED.
15. Legal review: PASS - `LEGAL_REVIEW_PENDING` in queue/task_state; queue `completion_claim=false`; no completion claim in impl/UNIT doc. UNIT doc references this adversarial doc by its exact mixed-case filename `ADVERSARIAL_TobaccoTaxArt47ConversionMattersDelegation.md`.

Review scope note: transcription/codepoint fidelity and the formal gate only; not a legal-correctness opinion.
