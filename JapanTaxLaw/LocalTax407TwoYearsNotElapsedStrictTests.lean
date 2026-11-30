import JapanTaxLaw.LocalTax407TwoYearsNotElapsedStrictSpec

/- Kernel-decided boundary checks for 「前号に規定する者を除くほか、拘禁刑以上の刑に処せられ、その執行を終わり、又は執行を受けることがなくなつてから二年を経過しない者」. -/
namespace JapanTaxLaw.LocalTax407TwoYearsNotElapsedStrict

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = true := by decide  -- zero
example : inScopeBool 1 = true := by decide  -- small_input
example : inScopeBool 1 = true := by decide  -- threshold_below
example : inScopeBool 2 = false := by decide  -- threshold_at (exclusive)
example : inScopeBool 3 = false := by decide  -- threshold_above
example : inScope 0 := by unfold inScope; decide  -- zero (Prop)
example : ¬ inScope 2 := by unfold inScope; decide  -- threshold_at (exclusive, Prop)
example : ¬ inScope 3 := by unfold inScope; decide  -- outside (Prop, above)
example : inScope 1 ↔ specInScope 1 := agree_scope 1
example (years : Nat) : inScope years ↔ specInScope years := agree_scope years

end JapanTaxLaw.LocalTax407TwoYearsNotElapsedStrict
