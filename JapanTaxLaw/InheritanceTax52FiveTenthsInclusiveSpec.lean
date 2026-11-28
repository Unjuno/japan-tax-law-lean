import JapanTaxLaw.InheritanceTax52FiveTenthsInclusive

/-
# InheritanceTax52FiveTenthsInclusiveSpec — independent spec for 相続税法 Num 52/1

Needle 「五以上である場合における延納相続税額」.
The implementation uses `5 <= tenths`; this independent spec states the
statutory INCLUSIVE boundary as `5 <= tenths`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.InheritanceTax52FiveTenthsInclusive

open JapanTaxLaw.TaxFinance

def specInScope (tenths : Nat) : Prop := 5 <= tenths

theorem agree_scope (tenths : Nat) : inScope tenths ↔ specInScope tenths := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.InheritanceTax52FiveTenthsInclusive
