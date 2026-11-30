import JapanTaxLaw.InheritanceTax19_2TwoInclusive

/-
# InheritanceTax19_2TwoInclusiveSpec — independent spec for 相続税法 Num 19_2(1)

Needle 「額をもつてその納付すべき相続税額とし、第一号に掲げる金額が第二号に掲げる金額以下であるときは、その納付すべき相続税額は、ないものとする。一当」.
The implementation uses `amount <= 2`; this independent spec states the
statutory INCLUSIVE boundary as `amount <= 2`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.InheritanceTax19_2TwoInclusive

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := amount <= 2

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.InheritanceTax19_2TwoInclusive
