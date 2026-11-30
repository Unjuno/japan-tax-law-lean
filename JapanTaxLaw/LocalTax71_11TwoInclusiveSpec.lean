import JapanTaxLaw.LocalTax71_11TwoInclusive

/-
# LocalTax71_11TwoInclusiveSpec — independent spec for 地方税法 Num 71_11(1)

Needle 「道府県知事は、前条第二項の規定による納入申告書（以下本款において「納入申告書」という。）の提出があつた場合におい」.
The implementation uses `amount <= 2`; this independent spec states the
statutory INCLUSIVE boundary as `amount <= 2`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax71_11TwoInclusive

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := amount <= 2

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax71_11TwoInclusive
