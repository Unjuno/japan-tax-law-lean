import JapanTaxLaw.LocalTax154LoadAtMost2TonsInclusiveSpec

/- Kernel-decided boundary checks for 「（２）　最大積載量が一トンを超え、二トン以下のもの」. -/
namespace JapanTaxLaw.LocalTax154LoadAtMost2TonsInclusive

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = true := by decide  -- zero
example : inScopeBool 1 = true := by decide  -- small_input
example : inScopeBool 1 = true := by decide  -- threshold_below
example : inScopeBool 2 = true := by decide  -- threshold_at (inclusive)
example : inScopeBool 3 = false := by decide  -- threshold_above
example : inScope 0 := by unfold inScope; decide  -- zero (Prop)
example : inScope 2 := by unfold inScope; decide  -- threshold_at (inclusive, Prop)
example : ¬ inScope 3 := by unfold inScope; decide  -- outside (Prop)
example : inScope 2 ↔ specInScope 2 := agree_scope 2
example (load : Nat) : inScope load ↔ specInScope load := agree_scope load

end JapanTaxLaw.LocalTax154LoadAtMost2TonsInclusive
