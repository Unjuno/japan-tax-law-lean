import JapanTaxLaw.TaxSavingsPenaltyCeiling

/-!
# TaxSavingsPenaltyCeilingSpec — independent spec for 納税貯蓄組合法 第14条第1項

Pinned source: `data/raw/326AC1000000145_20211122_503AC0000000046.law.json`
Law id: `326AC1000000145`
Revision: `326AC1000000145_20211122_503AC0000000046`
Source SHA-256: `FC6C4CA152291C10C1218A62303A879195BFBBE95A056D0E264EE0315BBC4E2B`
Statutory article: 第14条（第1項）
Normative unit: NORM|91349ec2d835e0fe4fdd63ea17f15c1ce9a98c22d91c36f03bea07410596f64e
Source sentence (Paragraph 1): 次の各号のいずれかに該当する者は、十万円以下の過料に処する。

The implementation states the ceiling as `penaltyAmount ≤ penaltyCeilingYen`.
The independent specification uses a separately declared threshold and the
truncated-subtraction form. The bridge theorem proves equivalence for every
amount; the enumerated liable persons and fine procedure remain out of scope.
-/

namespace JapanTaxLaw.TaxSavingsPenaltyCeiling

open JapanTaxLaw.TaxFinance

/-- Independent literal for 十万円; deliberately not imported from the implementation. -/
def specPenaltyCeilingYen : Money := 100_000

/-- Independent spec: truncated-subtraction formulation (different from ≤). -/
def specWithinPenaltyCeiling (penaltyAmount : Money) : Prop :=
  penaltyAmount - specPenaltyCeilingYen = 0

/-- Correspondence for all amounts. Universal, kernel-checked. -/
theorem agree_penalty_ceiling (penaltyAmount : Money) :
    withinPenaltyCeiling penaltyAmount ↔ specWithinPenaltyCeiling penaltyAmount := by
  unfold withinPenaltyCeiling specWithinPenaltyCeiling
  rw [penaltyCeilingYen, specPenaltyCeilingYen]
  exact Nat.sub_eq_zero_iff_le.symm

/-- Boundary: a fine exactly at the ceiling (¥100,000) is within it. -/
theorem at_ceiling : withinPenaltyCeiling penaltyCeilingYen := by
  unfold withinPenaltyCeiling
  exact Nat.le_refl penaltyCeilingYen

/-- Boundary: a fine one yen over the ceiling is outside it. -/
theorem one_over_fails : ¬ withinPenaltyCeiling (penaltyCeilingYen + 1) := by
  unfold withinPenaltyCeiling penaltyCeilingYen
  decide

/-- Monotonicity: a smaller fine also satisfies the ceiling. -/
theorem penalty_monotone {a b : Money} (h : withinPenaltyCeiling a) (hle : b ≤ a) :
    withinPenaltyCeiling b := by
  unfold withinPenaltyCeiling at h ⊢
  exact Nat.le_trans hle h

/-- Finite smoke check (Bool) only; `agree_penalty_ceiling` is the universal proof. -/
def checkPenaltyCeiling (amount : Money) : Bool := amount <= penaltyCeilingYen

example : checkPenaltyCeiling 0 = true := by decide
example : checkPenaltyCeiling 100_000 = true := by decide
example : checkPenaltyCeiling 100_001 = false := by decide

end JapanTaxLaw.TaxSavingsPenaltyCeiling
