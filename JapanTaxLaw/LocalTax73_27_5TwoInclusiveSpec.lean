import JapanTaxLaw.LocalTax73_27_5TwoInclusive

/-
# LocalTax73_27_5TwoInclusiveSpec — independent spec for 地方税法 Num 73_27_5(2)

Needle 「同条第二項中「当該取得の日から二年以内」とあるのは「建築施設の部分の」.
The implementation uses `amount <= 2`; this independent spec states the
statutory INCLUSIVE boundary as `amount <= 2`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax73_27_5TwoInclusive

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := amount <= 2

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax73_27_5TwoInclusive
