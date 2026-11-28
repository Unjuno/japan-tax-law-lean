import JapanTaxLaw.InheritanceTax38FiveTenthsInclusive

/-
# InheritanceTax38FiveTenthsInclusiveSpec — independent spec for 相続税法 Num 38/2

Needle 「五以上である場合には、延納税額を不動産等の価額」.
The implementation uses `5 <= tenths`; this independent spec states the
statutory INCLUSIVE boundary as `5 <= tenths`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.InheritanceTax38FiveTenthsInclusive

open JapanTaxLaw.TaxFinance

def specInScope (tenths : Nat) : Prop := 5 <= tenths

theorem agree_scope (tenths : Nat) : inScope tenths ↔ specInScope tenths := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.InheritanceTax38FiveTenthsInclusive
