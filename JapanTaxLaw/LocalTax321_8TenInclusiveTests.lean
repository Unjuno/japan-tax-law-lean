import JapanTaxLaw.LocalTax321_8TenInclusiveSpec

/- Kernel-decided boundary checks for 「び次項において「被合併法人等」という。）の当該適格合併の日前十年以内に開始し、又は当該残余財産の確定の日の翌日前十年以内に開始し」. -/
namespace JapanTaxLaw.LocalTax321_8TenInclusive

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = true := by decide  -- zero
example : inScopeBool 1 = true := by decide  -- small_input
example : inScopeBool 9 = true := by decide  -- threshold_below
example : inScopeBool 10 = true := by decide  -- threshold_at (inclusive)
example : inScopeBool 11 = false := by decide  -- threshold_above
example : inScope 0 := by unfold inScope; decide  -- zero (Prop)
example : inScope 10 := by unfold inScope; decide  -- threshold_at (inclusive, Prop)
example : ¬ inScope 11 := by unfold inScope; decide  -- outside (Prop)
example : inScope 10 ↔ specInScope 10 := agree_scope 10
example (amount : Nat) : inScope amount ↔ specInScope amount := agree_scope amount

end JapanTaxLaw.LocalTax321_8TenInclusive
