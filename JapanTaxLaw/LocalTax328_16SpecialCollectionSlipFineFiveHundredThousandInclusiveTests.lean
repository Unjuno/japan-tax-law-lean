import JapanTaxLaw.LocalTax328_16SpecialCollectionSlipFineFiveHundredThousandInclusiveSpec

/- Kernel-decided boundary checks for 「一年以下の拘禁刑又は五十万円以下の罰金に処する。一第三百二十八条の十四に規定する特別徴収票をその提出期限までに市町村長に提出せず、又は当該特別徴収票に偽りの記載をして市町村長に提出したと」. -/
namespace JapanTaxLaw.LocalTax328_16SpecialCollectionSlipFineFiveHundredThousandInclusive

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = true := by decide  -- zero
example : inScopeBool 1 = true := by decide  -- small_input
example : inScopeBool 499_999 = true := by decide  -- threshold_below
example : inScopeBool 500_000 = true := by decide  -- threshold_at (inclusive)
example : inScopeBool 500_001 = false := by decide  -- threshold_above
example : inScope 0 := by unfold inScope; decide  -- zero (Prop)
example : inScope 500_000 := by unfold inScope; decide  -- threshold_at (inclusive, Prop)
example : ¬ inScope 500_001 := by unfold inScope; decide  -- outside (Prop)
example : inScope 500_000 ↔ specInScope 500_000 := agree_scope 500_000
example (amount : Nat) : inScope amount ↔ specInScope amount := agree_scope amount

end JapanTaxLaw.LocalTax328_16SpecialCollectionSlipFineFiveHundredThousandInclusive
