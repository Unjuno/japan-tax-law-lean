import JapanTaxLaw.InheritTax21_9_4DonorAge60InclusiveSpec

/- Kernel-decided boundary checks for 「六十歳以上の者からの贈与により財産を取得した場合にその年の中途においてその者の養子となつたこと」. -/
namespace JapanTaxLaw.InheritTax21_9_4DonorAge60Inclusive

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = false := by decide  -- zero
example : inScopeBool 1 = false := by decide  -- small_input
example : inScopeBool 59 = false := by decide  -- threshold_below
example : inScopeBool 60 = true := by decide  -- threshold_at (inclusive)
example : inScopeBool 61 = true := by decide  -- threshold_above
example : ¬ inScope 0 := by unfold inScope; decide  -- zero (Prop)
example : inScope 60 := by unfold inScope; decide  -- threshold_at (inclusive, Prop)
example : ¬ inScope 59 := by unfold inScope; decide  -- outside (Prop)
example : inScope 60 ↔ specInScope 60 := agree_scope 60
example (age : Nat) : inScope age ↔ specInScope age := agree_scope age

end JapanTaxLaw.InheritTax21_9_4DonorAge60Inclusive
