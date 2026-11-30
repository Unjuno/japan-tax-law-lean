import JapanTaxLaw.SakeRiceIngredientRatioFiftyPercent

/-
# SakeRiceIngredientRatioFiftyPercentSpec — 酒税法 3 の独立定式

Pinned: law 328AC0000000006, Article 3; needle 「…重量の合計が米…重量の
百分の五十を超えないものに限る」.

Independent restatement: non-rice ingredient weight must not exceed half the
rice weight, expressed as a cross-multiplied integer inequality. Agreement is
a separate bridge.
-/

namespace JapanTaxLaw.SakeRiceIngredientRatioFiftyPercent

/-- 独立定式: 100。 -/
def specBase : Nat := 100

/-- 独立定式: 50。 -/
def specCap : Nat := 50

/-- 独立定式: 100*other <= 50*rice。 -/
def specWithin (otherWeight riceWeight : Nat) : Bool :=
  specBase * otherWeight <= specCap * riceWeight

theorem agreeBase : percentBase = specBase := by rfl
theorem agreeCap : capPercent = specCap := by rfl

theorem agreeWithin (o r : Nat) :
    withinCap o r = specWithin o r := by
  unfold withinCap specWithin
  rw [agreeBase, agreeCap]

example : specWithin 50 100 = true := by decide
example : specWithin 51 100 = false := by decide

end JapanTaxLaw.SakeRiceIngredientRatioFiftyPercent
