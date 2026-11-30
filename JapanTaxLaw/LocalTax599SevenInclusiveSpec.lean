import JapanTaxLaw.LocalTax599SevenInclusive

/-
# LocalTax599SevenInclusiveSpec — independent spec for 地方税法 Num 599(1)

Needle 「七月一日前一年以内に基準面積以上の土地を取得」.
The implementation uses `7 <= amount`; this independent spec states the
statutory INCLUSIVE boundary as `7 <= amount`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax599SevenInclusive

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := 7 <= amount

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax599SevenInclusive
