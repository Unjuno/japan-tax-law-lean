import JapanTaxLaw.LocalTax352_3TwoRebuildsInclusiveSpec

/- Kernel-decided boundary checks for 「二回以上改築された場合には、その最初に改築された日」. -/
namespace JapanTaxLaw.LocalTax352_3TwoRebuildsInclusive

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = false := by decide  -- zero
example : inScopeBool 1 = false := by decide  -- small_input
example : inScopeBool 1 = false := by decide  -- threshold_below
example : inScopeBool 2 = true := by decide  -- threshold_at (inclusive)
example : inScopeBool 3 = true := by decide  -- threshold_above
example : ¬ inScope 0 := by unfold inScope; decide  -- zero (Prop)
example : inScope 2 := by unfold inScope; decide  -- threshold_at (inclusive, Prop)
example : ¬ inScope 1 := by unfold inScope; decide  -- outside (Prop)
example : inScope 2 ↔ specInScope 2 := agree_scope 2
example (count : Nat) : inScope count ↔ specInScope count := agree_scope count

end JapanTaxLaw.LocalTax352_3TwoRebuildsInclusive
