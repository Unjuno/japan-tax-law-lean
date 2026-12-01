import JapanTaxLaw.RateTruncateTenPercent

/-
# RateTruncateTenPercentSpec — 阪神淡路震災特例法施行令 23(2) の独立定式

Pinned: law 407CO0000000029, revision 407CO0000000029_20110101_422CO0000000058,
Article 23 Paragraph 2; needle 「前項の割合に百分の十未満の端数があるときは、
その端数を切り捨てる」.

Independent restatement: the percentage is discretised downward to multiples of
ten. Agreement with the implementation is a separate bridge.
-/

namespace JapanTaxLaw.RateTruncateTenPercent

/-- 独立定式: 百 = 100。 -/
def specBase : Nat := 100

/-- 独立定式: 十 = 10。 -/
def specBand : Nat := 10

/-- 独立定式: (percent / 10) * 10。 -/
def specTruncate (percent : Nat) : Nat :=
  (percent / specBand) * specBand

theorem agreeBase : percentBase = specBase := by rfl
theorem agreeBand : band = specBand := by rfl

theorem agreeTruncate (percent : Nat) :
    truncateTen percent = specTruncate percent := by
  unfold truncateTen specTruncate
  rw [agreeBand]

example : specTruncate 19 = 10 := by decide
example : specTruncate 100 = 100 := by decide

end JapanTaxLaw.RateTruncateTenPercent
