import JapanTaxLaw.LocalTax314_7GiftReturnThirtyPercentInclusive

/-
# LocalTax314_7GiftReturnThirtyPercentInclusiveSpec — independent spec for 地方税法 Num 314_7/2

Needle 「三十に相当する金額以下であること」.
The implementation uses `amount <= 30`; this independent spec states the
statutory INCLUSIVE boundary as `amount <= 30`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax314_7GiftReturnThirtyPercentInclusive

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := amount <= 30

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax314_7GiftReturnThirtyPercentInclusive
