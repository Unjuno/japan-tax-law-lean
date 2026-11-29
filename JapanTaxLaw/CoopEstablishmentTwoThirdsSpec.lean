import JapanTaxLaw.CoopEstablishmentTwoThirds

/-
# CoopEstablishmentTwoThirdsSpec — 酒販組合設立 三分の二要件 の独立定式

Pinned: law 328AC0000000007, Article 14; needle 「…総数の三分の二以上でなければ…」.

Independent restatement: members must be at least two-thirds of eligible
persons, expressed as a cross-multiplied integer inequality. Agreement is a
separate bridge.
-/

namespace JapanTaxLaw.CoopEstablishmentTwoThirds

/-- 独立定式: 分母 3。 -/
def specDen : Nat := 3

/-- 独立定式: 分子 2。 -/
def specNum : Nat := 2

/-- 独立定式: 3*members >= 2*eligible。 -/
def specQualifies (members eligible : Nat) : Bool :=
  specDen * members >= specNum * eligible

theorem agreeDen : fractionDenominator = specDen := by rfl
theorem agreeNum : fractionNumerator = specNum := by rfl

theorem agreeQualifies (members eligible : Nat) :
    qualifies members eligible = specQualifies members eligible := by
  unfold qualifies specQualifies
  rw [agreeDen, agreeNum]

example : specQualifies 2 3 = true := by decide
example : specQualifies 1 3 = false := by decide

end JapanTaxLaw.CoopEstablishmentTwoThirds
