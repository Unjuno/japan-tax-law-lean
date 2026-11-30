import JapanTaxLaw.LocalTax321_8TenInclusive

/-
# LocalTax321_8TenInclusiveSpec — independent spec for 地方税法 Num 321_8(15)

Needle 「び次項において「被合併法人等」という。）の当該適格合併の日前十年以内に開始し、又は当該残余財産の確定の日の翌日前十年以内に開始し」.
The implementation uses `amount <= 10`; this independent spec states the
statutory INCLUSIVE boundary as `amount <= 10`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax321_8TenInclusive

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := amount <= 10

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax321_8TenInclusive
