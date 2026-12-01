# Independent adversarial review — 相続税法 第32条(1) 第9号 DELEGATION

Unit: NORM|883148d90edf3fe071e3dc5012205b766888c9525a0ee25cf72b0cbda54a533b
Verbatim source text (copied from `build/task_queue.json` field `norm_fragment`, not hand-typed): 「イ及びロに類する事由として政令で定める事由」

## Verdict: NO FINDINGS

I independently re-derived all 15 mandated checks from the authoritative raw snapshot, the queue, `data/INVENTORY.json`, the Lean sources, the audit script, a Lean axioms probe and a fresh `lake build`. No concrete defect was found.

Note on empty evidence: at review time the queue entry has `status=NOT_STARTED`, `evidence={}`, and all seven `artifacts.*` strings empty. Per the task this is expected bookkeeping and is **not** recorded as a finding. `legal_review=LEGAL_REVIEW_PENDING` and `completion_claim=false`; no completion claim is made here.

## Reproduced checks (evidence)

1. **Raw SHA256** — `data/raw/325AC0000000073_20260401_506AC0000000008.law.json` hashes to `c01bb9be910ce849c82e26f1dd5d262ddf5bb55a1bf042512451460f275043a7` (856326 bytes), matching the mandated value and the queue's `source_sha256`.
2. **Needle uniqueness / location / semantics** — the needle occurs exactly once (one string value, one substring occurrence) among all strings of the raw law. Independent tag walk: `Law(Era=Showa,Year=25,Num=073,LawType=Act)` → `LawBody` → `MainProvision` → `Chapter Num=4` → `Article Num=32` → `Paragraph Num=1` → `Item Num=9` → `Subitem1 Num=3` → `Subitem1Sentence` → `Sentence Num=1` → needle. Delegation semantics confirmed: the provision vests the designation of analogous causes in cabinet order (政令), and nothing more.
3. **source_path exact** — `LawBody[3]/MainProvision/MainProvision[3]/Article:32/Article#32/Paragraph#1/Item#9/Subitem1#3/Subitem1Sentence/Sentence#1` appears verbatim in impl line 14 and unit doc line 9 and equals the queue's `source_path`.
4. **INVENTORY identity** — exactly one law with `law_id=325AC0000000073`: `official_title=相続税法`, `law_num=昭和二十五年法律第七十三号`, `law_type=Act`, `current_revision.law_revision_id=325AC0000000073_20260401_506AC0000000008`, `raw_snapshot.source_sha256=C01BB9BE...043A7`.
5. **Queue metadata** — `kind=DELEGATION`, `kinds=['DELEGATION']`, `unhandled_conditions=[]`, `dependencies=[]`; `norm_fragment` and `text` both equal the needle.
6. **Fidelity** — impl exposes only the Bool designation gate `inScope (cabinetDesignated : Bool) : Bool := cabinetDesignated`; two boundary theorems only. No cabinet-order content and no イ/ロ content invented. `NOT MODELLED` is documented in impl lines 28-30, spec line 14, unit doc lines 19/27-28. All needle occurrences have codepoints U+30A4 U+53CA U+3073 U+30ED U+306B U+985E U+3059 U+308B U+4E8B U+7531 U+3068 U+3057 U+3066 U+653F U+4EE4 U+3067 U+5B9A U+3081 U+308B U+4E8B U+7531 (イ=U+30A4, ロ=U+30ED).
7. **Needle verbatim everywhere** — exactly one occurrence in impl, spec, tests, unit doc and this review doc; strict near-miss variants (イ/ロ lookalikes, 省令/法律 substitutions, truncated or altered phrases) are absent. The only apparent substring hits were strict prefixes of the genuine needle, not defects.
8. **Audit** — `scripts/ci/transcription_audit.py`:5612-5615 yields name `inheritance tax law art.32 analogous cause delegation - InheritanceTaxArt32AnalogousCauseDelegation.lean` (unique in file), law `325AC0000000073`, whole-law `file` locator with `title=None`, and escaped literal `\u30a4\u53ca\u3073\u30ed...` which decodes byte-for-byte to the needle. Fresh run: 865 PASS lines, 0 FAIL, `transcription audit: 865/865 checks passed`, with the unit's own PASS at log line 865.
9. **Imports** — `JapanTaxLaw.lean` lines 1312/1313/1314 each contain exactly one exact-line import of the impl, spec and tests respectively (no duplicates).
10. **No forbidden tokens in proof bodies** — after stripping `/-! ... -/` doc comments and `--` comments, impl/spec/tests contain none of `sorry`, `admit`, `axiom`, `Classical.choice`, `simp`, `decide`, `omega`, `aesop`. (The words `sorry`/`admit`/`axiom`/`Classical.choice` appear only in the impl doc comment line 32 as a negative claim.)
11. **Axioms** — `lake env lean _adv32_axioms.lean` with `#print axioms` for all three theorems printed: `designated_in_scope` … does not depend on any axioms; `undesignated_out_of_scope` … does not depend on any axioms; `spec_agreement` … does not depend on any axioms.
12. **Independent spec** — impl `inScope : Bool -> Bool` (identity) vs spec `SpecInScope (b : Bool) : Prop := b = true`: representationally distinct. `spec_agreement (b) : inScope b = true ↔ SpecInScope b := by cases b <;> rfl` proves agreement by kernel cases (no decide/simp/propext).
13. **Build** — fresh `lake build` completed successfully: `Build completed successfully (2971 jobs).`
14. **No cross-law constant** — impl imports only the shared base `JapanTaxLaw.TaxFinance` (same convention as sibling units, e.g. `InheritanceTaxArt59SupplementaryReading.lean` line 1); spec imports only the impl; tests import only the spec. No law-specific constant from another statute is referenced. Cabinet-order content, items イ/ロ content and legal correctness are explicitly NOT MODELLED.
15. **Legal review** — queue `legal_review=LEGAL_REVIEW_PENDING`, `completion_claim=false`; unit doc line 20 records the same. Neither doc claims completion.

## Residual scope

This is a transcription/kernel-fidelity review only. It does not certify legal correctness or substitute for human legal review, which remains `LEGAL_REVIEW_PENDING`.
