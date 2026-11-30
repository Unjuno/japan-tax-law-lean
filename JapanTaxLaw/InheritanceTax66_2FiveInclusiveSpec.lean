import JapanTaxLaw.InheritanceTax66_2FiveInclusive

/-
# InheritanceTax66_2FiveInclusiveSpec — independent spec for 相続税法 Num 66_2(2)

Needle 「ロ被相続人の相続の開始前五年以内において当該被相続人に係」.
The implementation uses `amount <= 5`; this independent spec states the
statutory INCLUSIVE boundary as `amount <= 5`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.InheritanceTax66_2FiveInclusive

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := amount <= 5

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.InheritanceTax66_2FiveInclusive
