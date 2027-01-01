# Mechanical review — CovidRenovationNetCostThreshold1M

Unit `NORM|b1fcb66c364f1c254becd34724574c57df6639895e68f044335021589552d4b0`; law `502AC0000000025`, current revision `502AC0000000025_20260401_508AC0000000012`, Article 6-2(9).

- **H**: the pinned source sentence, coordinates, current enforced revision and raw-file digest match the queue unit.
- **T**: the implementation uses `Nat` subtraction, which saturates when subsidy exceeds cost. The independent specification now states the signed-integer inequality directly; `agreesWithSpec` proves that the threshold Boolean is equivalent for all natural inputs, including subsidy greater than cost.
- **D**: “百万円を超える” is a strict `> 1,000,000` condition after subsidy deduction. Equality fails; one yen above passes.
- **C**: the output models only this threshold predicate. It does not report a negative net-cost amount. Work qualification, subsidy classification, and the other delegated requirements remain outside the model.
- **U**: this does not determine eligibility for the larger tax special measure. The model has not received human legal review. Legal review remains **LEGAL_REVIEW_PENDING**.

### CovidRenovationNetCostThreshold1M.lean

This is a mechanical adversarial pass based on an independent re-extraction (独立再抽出) of the pinned primary text and a direct comparison (照合) with the narrow Boolean model. The H/T/D/C/U adversarial record is not a human legal opinion.

- **H**: independently re-extracted the sentence at `LawBody[1]/MainProvision/MainProvision[6]/Article:6_2/Article#6_2/Paragraph#9/ParagraphSentence/Sentence#1` from the pinned current-enforced revision. The sentence includes the net-of-subsidy amount, the strict one-million-yen threshold, and a separate delegated-requirements clause.
- **T**: compared the implementation's saturating `Nat` subtraction with the independent inequality `subsidy + 1_000_000 < cost`. When subsidy exceeds cost, both sides are false; the formal bridge covers all `Nat` inputs.
- **D**: checked the equality boundary (`¥1,000,000` fails), the one-yen-over boundary (passes), and the subsidy-adjusted equality and subsidy-over-cost cases in kernel examples.
- **C**: the implementation accepts cost and subsidy amounts as inputs. It does not decide whether work qualifies, whether an amount is legally a subsidy, or whether the other delegated requirements are met.
- **U**: a caller could supply amounts or classifications that do not satisfy the law's definitions; this unit does not validate them. The test suite proves the threshold slice only. Human legal review remains **LEGAL_REVIEW_PENDING**.
