# Independent adversarial review — Inheritance Tax Act art.52(6) DELEGATION

Unit: `NORM|ffe3633e23802cfb75bee10c0c2b9f68bdd090dcc8b7631e7a0537a210dd09c4`

Verbatim source text (copied programmatically from `build/task_queue.json` by `normative_id`, not hand-typed): 「前各項に定めるもののほか、延納の許可、却下、取下げ又は取消しに係る利子税の額の計算について必要な事項は、政令で定める。」

## Verdict: ONE DOCUMENTATION FINDING; no defect in the Lean model or proofs

The unit implementation, spec, tests, audit wiring and kernel proofs pass every mandated
check reproduced below. The only concrete defect is a stale audit count in the unit
documentation (finding F1). This review is **not** a legal-correctness sign-off:
the queue records `legal_review = LEGAL_REVIEW_PENDING` and `completion_claim = false`
for this unit, and that status is unchanged here. No completion claim is made.

## F1 (documentation, low severity) — stale transcription-audit count

`docs/UNIT_InheritanceTaxArt52ExtensionInterestDelegation.md`, line 18, states:

    | D | PASS — transcription audit 874/874. |

The actual run of `python scripts/ci/transcription_audit.py` today prints
`transcription audit: 876/876 checks passed` (output line 878; the two PASS lines for
these units are lines 873 and 874). `checks()` itself yields 876 checks, not 874.
The claim is factually stale/false; it should read 876/876. It does not affect any
Lean theorem or the transcription of this unit's needle. The same stale number also
appears in the two sibling review docs for art.46(12)/art.48-2(7) and their unit docs,
so it looks systemic rather than unit-specific.

## Reproduced checks

1. **Raw SHA256** — `data/raw/325AC0000000073_20260401_506AC0000000008.law.json`
   recomputed as `c01bb9be910ce849c82e26f1dd5d262ddf5bb55a1bf042512451460f275043a7`;
   equals the queue `source_sha256`. `data/INVENTORY.json` agrees (`law_id` 325AC0000000073,
   title 相続税法, `law_type` Act, revision 325AC0000000073_20260401_506AC0000000008,
   snapshot sha256 same, case-insensitive hex).
2. **Needle at exact queue source_path** — reimplemented the queue's own tag walk
   (`scripts/ci/task_queue.py:iter_articles` plus `scripts/ci/normative_core.py:iter_text_units`)
   over the pinned `law_full_text` tree. Exactly one text span equals the needle, and
   its path is exactly `LawBody[3]/MainProvision/MainProvision[6]/Article:52/Article#52/Paragraph#6/ParagraphSentence/Sentence#1`. Flattened-law occurrences: 1; UTF-8 byte occurrences
   in the raw file: 1. Semantics: a cabinet-order prescription clause ("prescribed by
   cabinet order"), i.e. DELEGATION, not a numeric calculation rule.
3. **source_path** — byte-identical in the queue, in the implementation header
   (`JapanTaxLaw/InheritanceTaxArt52ExtensionInterestDelegation.lean`, line 14) and in the unit doc (line 9).
4. **Inventory identity** — checked in item 1; no law-identity mismatch.
5. **Queue metadata** — `kind = DELEGATION`, `unhandled_conditions = []`,
   `dependencies = []`, `provision = MAIN`. No secondary kind is recorded.
6. **Fidelity** — the only computable object is `inScope : Bool -> Bool`, the
   caller-established cabinet-order designation gate. No cabinet-order text, rate,
   amount, or legal conclusion is invented. Both the implementation and the unit doc
   explicitly record "Cabinet-order content and legal correctness are NOT MODELLED".
   Codepoint check: the needle above is exactly the queue string; the same exact
   string occurs once in the implementation, once in the tests and once in the unit
   doc, with no near-miss variant of the opening phrase.
7. **Needle verbatim** — present exactly once, inside 「...」, in the implementation,
   the tests, the unit doc and this review; no hand-typed variant.
8. **Audit** — `scripts/ci/transcription_audit.py:checks()` yields 876 checks; our two
   check names each occur once; both use the whole-law `file` locator with law
   `325AC0000000073`; each `\u...` literal decodes exactly to the corresponding queue
   needle. Running the script: `transcription audit: 876/876 checks passed`.
   Note: globally 32 check names are duplicated (33 extra instances); neither of
   this review's two names is among them. That pre-existing global condition is not
   a defect of either unit.
9. **Imports** — `JapanTaxLaw.lean` imports each of the three modules for this unit
   exactly once (exact-line counts: `InheritanceTaxArt52ExtensionInterestDelegation.lean`, `InheritanceTaxArt52ExtensionInterestDelegationSpec.lean`,
   `InheritanceTaxArt52ExtensionInterestDelegationTests.lean`).
10. **No placeholders/simp in proofs** — the only proof bodies are `:= rfl` (two
    boundary theorems) and `by cases b <;> rfl` (agreement). Occurrences of the
    words `sorry`, `admit`, `axiom`, `Classical` are in the doc comment "No `sorry`,
    `admit`, `axiom` or `Classical.choice`"; `simp` appears only in the spec comment
    "no decide/simp/propext". No such token is executable.
11. **#print axioms** — probe `_rev_axioms.lean` placed in the parent directory
    `D:\CodexData\Temp\opencode\` (not in the repo) and run with
    `set PATH=C:\Users\user\.elan\bin;%PATH% && lake env lean _rev_axioms.lean` from the repo
    workdir. All six theorems (three per unit) reported "does not depend on any axioms".
12. **Independent spec** — `SpecInScope (b : Bool) : Prop := b = true` is
    representationally distinct from the implementation's Bool-identity gate;
    `spec_agreement (b) : inScope b = true <-> SpecInScope b` is proved by
    `cases b <;> rfl`.
13. **Full build** — `lake build` completed with exit code 0.
14. **No dependencies / cross-law constant** — queue `dependencies = []`; the modules
    import only `JapanTaxLaw.TaxFinance` and their own spec/tests chain; no cross-law
    constant is introduced. Cabinet-order content and legal correctness remain
    NOT MODELLED, as documented.
15. **Review status** — `LEGAL_REVIEW_PENDING`, `completion_claim = false`; this
    adversarial review does not change either.

## Bottom line

Apart from F1 (a stale number in the unit doc), no concrete defect was found in this
unit. The model is a deliberately minimal designation gate, and no legal correctness
claim is made.
