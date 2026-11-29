import JapanTaxLaw.LocalTax314_7EighteenMillionInclusive

/-
# LocalTax314_7EighteenMillionInclusiveSpec — independent spec for 地方税法 Num 314_7/11

Needle 「超え千八百万円以下の金額」.
The implementation uses `amount <= 18_000_000`; this independent spec states the
statutory INCLUSIVE boundary as `amount <= 18_000_000`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax314_7EighteenMillionInclusive

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := amount <= 18_000_000

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax314_7EighteenMillionInclusive
