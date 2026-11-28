import JapanTaxLaw.LocalTax294_3TwoOrMoreBeneficiariesDelegation

/-
# LocalTax294_3TwoOrMoreBeneficiariesDelegationSpec — independent spec for 地方税法 Num 294_3/3

Needle 「受益者が二以上ある場合における第一項の規定の適用、前項」.
The implementation uses `2 <= beneficiaries`; this independent spec states the
statutory INCLUSIVE boundary as `2 <= beneficiaries`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax294_3TwoOrMoreBeneficiariesDelegation

open JapanTaxLaw.TaxFinance

def specInScope (beneficiaries : Nat) : Prop := 2 <= beneficiaries

theorem agree_scope (beneficiaries : Nat) : inScope beneficiaries ↔ specInScope beneficiaries := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax294_3TwoOrMoreBeneficiariesDelegation
