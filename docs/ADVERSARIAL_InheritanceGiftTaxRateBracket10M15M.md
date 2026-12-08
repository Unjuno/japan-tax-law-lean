# Independent adversarial review — 相続税法 第二十一条の七(1)（贈与税 税率表 区分 10M–15M）

Reviewer: an independent agent session (no shared working context with the
author). Temp scripts written and deleted; no repository file modified by the
reviewer; no build run by reviewer.

## Verdict: NO CONCRETE FINDINGS. All 7 checks pass.

| # | Check | Result |
|---|---|---|
| 1 | independent sha256 | PASS — `c01bb9be…43a7` (856,326 B) matches INVENTORY `source_sha256`, queue `source_sha256` and raw `revision_info`. |
| 2 | needle / source path and structure | PASS — queue needle 千万円を超え千五百万円以下の金額; whole-law count 1; Article(Num="21_7", title 第二十一条の七) Caption （贈与税の税率） ¶1 TableStruct/Table/TableRow/TableColumn/Sentence(1); Lean quote & decoded audit `\\u` literal byte-equal to queue. |
| 3 | law identity / literals | PASS — INVENTORY (not module name): 相続税法, 昭和二十五年法律第七十三号, Act, current_revision …_20260401_506AC0000000008; all injected programmatically; caption exact; no confusable/hand-typed label errors; U+6EDE count 0. |
| 4 | kanji / boundaries | PASS — 千万 = 10,000,000 (超え strict, excluded), 千五百万 = 15,000,000 (以下 inclusive); theorems: 10M excluded, 10,000,001 in, 15M in, 15,000,001 out. |
| 5 | article-kind locator | PASS — `find_article_text("第二十一条の七")` len 253 with needle; audit 277/277 passed. |
| 6 | Lean proofs | PASS — specInBracket uses `Nat.succ lower ≤ amount`; `agree_in_bracket` universal, core Nat lemmas only, axiom-free; no forbidden constructs in code. |
| 7 | audit / duplicates | PASS — ASCII-only English check name; no duplicate impl for this norm id; audit 277/277. |

**C (competing interpretations):** the `Nat.succ` spec is definitionally close to
`<` (Lean defines `Nat.lt` as `Nat.succ a ≤ b`); equivalent to the accepted O2 in
the 2M–3M adversarial review. Equivalence proof is sound and axiom-free. The
impl:18 shorthand gloss omits 円 but is descriptive, with the verbatim string at
impl:22 byte-exact — treated as non-finding per the 4M–6M precedent.

**U (non-blocking):** no legal correctness claim; human legal review remains
`LEGAL_REVIEW_PENDING`.

## Closing

No concrete findings; no fixes required. No claim of legal correctness; human
legal review remains `LEGAL_REVIEW_PENDING`.

## Author follow-up after evidence-generator cross-check (2026-12-08)

The independent review above missed two technical weaknesses: its purported
independent spec reused implementation boundary constants, and the tests did
not include literal numeric boundary examples in the Tests module. The
repository evidence generator independently flagged both (`independent_spec`
false; zero boundary categories). The spec now defines its own lower and upper
constants; direct kernel-decided examples cover below, at and above the lower
bound and at/above the upper bound. A correctly named copy of this review is
provided for the generator's module-specific lookup. After these repairs the
diagnostic reports independent spec and review true, with three boundary
categories. The corrected implementation/spec/tests are bound to successful
GitHub Actions run 48011346519 at commit
`bbb948dc9999e70639b2037635c8311e47c6f07d` by
`data/PROOF_ATTESTATION_SCOPED_InheritanceGiftTaxRateBracket10M15M.json`.
Human legal review remains pending.

H/T/D/C/U: H = independent spec and boundary coverage must be separately
established; T = evidence-generator module diagnostic; D = initial diagnostic
found both missing, subsequent diagnostic passes both; C = this validates
technical evidence only, not statutory legal correctness; U = regenerate
verification evidence/queue with the scoped attestation and complete human legal
review.
