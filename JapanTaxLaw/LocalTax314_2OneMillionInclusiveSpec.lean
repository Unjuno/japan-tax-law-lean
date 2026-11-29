import JapanTaxLaw.LocalTax314_2OneMillionInclusive

/-
# LocalTax314_2OneMillionInclusiveSpec — independent spec for 地方税法 Num 314_2/1

Needle 「得金額が百万円以下である配偶者」.
The implementation uses `amount <= 1_000_000`; this independent spec states the
statutory INCLUSIVE boundary as `amount <= 1_000_000`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax314_2OneMillionInclusive

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := amount <= 1_000_000

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax314_2OneMillionInclusive
