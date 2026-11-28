import JapanTaxLaw.LocalTax312CapitalOver1BStrictSpec

/- Kernel-decided boundary checks for 「七　資本金等の額を有する法人で資本金等の額が十億円を超えるもののうち、従業者数の合計数が五十人以下であるもの」. -/
namespace JapanTaxLaw.LocalTax312CapitalOver1BStrict

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = false := by decide  -- zero
example : inScopeBool 1 = false := by decide  -- small_input
example : inScopeBool 999_999_999 = false := by decide  -- threshold_below
example : inScopeBool 1_000_000_000 = false := by decide  -- threshold_at (exclusive)
example : inScopeBool 1_000_000_001 = true := by decide  -- threshold_above
example : ¬ inScope 0 := by unfold inScope; decide  -- zero (Prop)
example : ¬ inScope 1_000_000_000 := by unfold inScope; decide  -- threshold_at (exclusive, Prop)
example : inScope 1_000_000_001 := by unfold inScope; decide  -- outside (Prop, above)
example : inScope 1_000_000_001 ↔ specInScope 1_000_000_001 := agree_scope 1_000_000_001
example (capital : Nat) : inScope capital ↔ specInScope capital := agree_scope capital

end JapanTaxLaw.LocalTax312CapitalOver1BStrict
