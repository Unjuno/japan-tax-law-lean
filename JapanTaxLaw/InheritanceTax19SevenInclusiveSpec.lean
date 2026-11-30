import JapanTaxLaw.InheritanceTax19SevenInclusive

/-
# InheritanceTax19SevenInclusiveSpec — independent spec for 相続税法 Num 19(1)

Needle 「七年以内に当該相続に」.
The implementation uses `amount <= 7`; this independent spec states the
statutory INCLUSIVE boundary as `amount <= 7`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.InheritanceTax19SevenInclusive

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := amount <= 7

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.InheritanceTax19SevenInclusive
