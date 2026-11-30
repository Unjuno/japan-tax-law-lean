import JapanTaxLaw.ErrorAmountThousandTruncate

/-
# ErrorAmountThousandTruncateSpec — law 346M50000008013 art.5 の独立定式

Pinned: law 346M50000008013, Article 5; needle 「…千円未満の端数金額がある
ときは、その端数金額を控除した金額…」.

Independent restatement: the error amount is rounded down to a 1000-yen
multiple. Agreement is a separate bridge.
-/

namespace JapanTaxLaw.ErrorAmountThousandTruncate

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

end JapanTaxLaw.ErrorAmountThousandTruncate
