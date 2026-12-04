import JapanTaxLaw.LocalFuelGrantThousandTruncate

/-
# LocalFuelGrantThousandTruncateSpec — 地方揮発油譲与税法施行規則 5 の独立定式

Pinned: law 330AC0000000113, Article 5; needle 「…千円未満の端数金額がある
ときは、その端数金額を控除した金額…」.

Independent restatement: the amount is rounded down to a multiple of 1000.
Agreement is a separate bridge.
-/

namespace JapanTaxLaw.LocalFuelGrantThousandTruncate

/-- 独立定式: 千 = 1000。 -/
def specUnit : Nat := 1000

/-- 独立定式: amount - amount % 1000。 -/
def specTruncate (amount : Nat) : Nat :=
  amount - amount % specUnit

theorem agreeUnit : truncateUnit = specUnit := by rfl

theorem agreeTruncate (amount : Nat) :
    truncate amount = specTruncate amount := by
  unfold truncate specTruncate
  rw [agreeUnit]

example : specTruncate 1499 = 1000 := by decide
example : specTruncate 1500 = 1000 := by decide

end JapanTaxLaw.LocalFuelGrantThousandTruncate
