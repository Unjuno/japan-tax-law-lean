import JapanTaxLaw.LocalTax72_80TwoInclusive

/-
# LocalTax72_80TwoInclusiveSpec — independent spec for 地方税法 Num 72_80/3

Needle 「二以上ある場合における第一項の規定の適用、前項に規定する信託財産の給付を受けることとされている者に該当するかどうかの判定その他前二項の規」.
The implementation uses `2 <= amount`; this independent spec states the
statutory INCLUSIVE boundary as `2 <= amount`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax72_80TwoInclusive

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := 2 <= amount

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax72_80TwoInclusive
