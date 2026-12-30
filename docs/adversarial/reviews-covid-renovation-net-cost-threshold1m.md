# Mechanical review — CovidRenovationNetCostThreshold1M

Unit `NORM|b1fcb66c364f1c254becd34724574c57df6639895e68f044335021589552d4b0`; law `502AC0000000025`, current revision `502AC0000000025_20260401_508AC0000000012`, Article 6-2(9).

- **H**: the pinned source sentence, coordinates, current enforced revision and raw-file digest match the queue unit.
- **T**: the implementation uses `Nat` subtraction, which saturates when subsidy exceeds cost. The independent specification now states the signed-integer inequality directly; `agreesWithSpec` proves that the threshold Boolean is equivalent for all natural inputs, including subsidy greater than cost.
- **D**: “百万円を超える” is a strict `> 1,000,000` condition after subsidy deduction. Equality fails; one yen above passes.
- **C**: the output models only this threshold predicate. It does not report a negative net-cost amount. Work qualification, subsidy classification, and the other delegated requirements remain outside the model.
- **U**: this does not determine eligibility for the larger tax special measure. The model and proof have not received an independent adversarial review or human legal review. Legal review remains **LEGAL_REVIEW_PENDING**.
