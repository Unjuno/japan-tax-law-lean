import JapanTaxLaw.LocalTax352_3TwoRebuildsInclusive

/-
# LocalTax352_3TwoRebuildsInclusiveSpec — independent spec for 地方税法 Num 352_3/1

Needle 「二回以上改築された場合には、その最初に改築された日」.
The implementation uses `2 <= count`; this independent spec states the
statutory INCLUSIVE boundary as `2 <= count`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax352_3TwoRebuildsInclusive

open JapanTaxLaw.TaxFinance

def specInScope (count : Nat) : Prop := 2 <= count

theorem agree_scope (count : Nat) : inScope count ↔ specInScope count := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax352_3TwoRebuildsInclusive
