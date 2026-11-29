import JapanTaxLaw.LocalTax314_7NineMillionInclusive

/-
# LocalTax314_7NineMillionInclusiveSpec — independent spec for 地方税法 Num 314_7/11

Needle 「円を超え九百万円以下の金額」.
The implementation uses `amount <= 9_000_000`; this independent spec states the
statutory INCLUSIVE boundary as `amount <= 9_000_000`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax314_7NineMillionInclusive

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := amount <= 9_000_000

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax314_7NineMillionInclusive
