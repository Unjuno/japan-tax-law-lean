import JapanTaxLaw.TaxFinance

/-
# UnevenTaxRateClamp — 震災復興特別交付税省令 art.2 第二号Ｊ（不均一課税税率の上下限制限）

Pinned: law 507M60000008043, revision 507M60000008043_20250425_000000000000000,
raw `data/raw/507M60000008043_20250425_000000000000000.law.json`, Article 2 item 2 Ｊ.

原文逐語: 「当該率が標準税率を超えるときは当該標準税率とし、当該率がそれぞれの税率区分に係る標準税率に０．１を乗じて得た率に満たないときは当該標準税率に０．１を乗じて得た率とする。」

Variables (Nat, rate units):
  `r` = 道県が適用する税率,
  `k` = 標準税率 × 0.1 (so standard = 10 * k; k is integral).
  `clampedRate r k` = upper-clamp at 10*k, lower-clamp at k.

Scope: ONLY the numeric clamping. The rate-table lookup, the underlying
standard-rate determination and all other items of art.2 are NOT MODELLED.
No `sorry`, `admit`, `axiom`, no `Classical.choice`.
-/
namespace JapanTaxLaw.UnevenTaxRateClamp

def clampedRate (r k : Nat) : Nat :=
  if r < k then k else if 10 * k < r then 10 * k else r

theorem atLeastFloor (r k : Nat) : k <= clampedRate r k := by
  unfold clampedRate
  by_cases h1 : r < k
  · simp [h1]
  · by_cases h2 : 10 * k < r
    · simp [h1, h2]
      omega
    · simp [h1, h2]
      omega

theorem atMostCeiling (r k : Nat) : clampedRate r k <= 10 * k := by
  unfold clampedRate
  by_cases h1 : r < k
  · simp [h1]
    omega
  · by_cases h2 : 10 * k < r
    · simp [h1, h2]
    · simp [h1, h2]
      omega

end JapanTaxLaw.UnevenTaxRateClamp
