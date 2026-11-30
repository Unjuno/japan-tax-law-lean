import JapanTaxLaw.LocalTax328_16SpecialCollectionSlipFineFiveHundredThousandInclusive

/-
# LocalTax328_16SpecialCollectionSlipFineFiveHundredThousandInclusiveSpec — independent spec for 地方税法 Num 328_16/2

Needle 「一年以下の拘禁刑又は五十万円以下の罰金に処する。一第三百二十八条の十四に規定する特別徴収票をその提出期限までに市町村長に提出せず、又は当該特別徴収票に偽りの記載をして市町村長に提出したと」.
The implementation uses `amount <= 500_000`; this independent spec states the
statutory INCLUSIVE boundary as `amount <= 500_000`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax328_16SpecialCollectionSlipFineFiveHundredThousandInclusive

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := amount <= 500_000

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax328_16SpecialCollectionSlipFineFiveHundredThousandInclusive
