import JapanTaxLaw.PaymentCapFiftyPercent

/-
# PaymentCapFiftyPercentSpec — law 328CO0000000407 art.31 但し書 の独立定式

Pinned: law 328CO0000000407, Article 31 proviso; needle 「…百分の五十に
相当する金額をこえてはならない」.

Independent restatement: the amount must not exceed half the tax, expressed as
a cross-multiplied integer inequality. Agreement is a separate bridge.
-/

namespace JapanTaxLaw.PaymentCapFiftyPercent

/-- 独立定式: 100。 -/
def specBase : Nat := 100

/-- 独立定式: 50。 -/
def specCap : Nat := 50

/-- 独立定式: 100*amount <= 50*tax。 -/
def specWithin (amount tax : Nat) : Bool :=
  specBase * amount <= specCap * tax

theorem agreeBase : percentBase = specBase := by rfl
theorem agreeCap : capPercent = specCap := by rfl

theorem agreeWithin (amount tax : Nat) :
    withinCap amount tax = specWithin amount tax := by
  unfold withinCap specWithin
  rw [agreeBase, agreeCap]

example : specWithin 50 100 = true := by decide
example : specWithin 51 100 = false := by decide

end JapanTaxLaw.PaymentCapFiftyPercent
