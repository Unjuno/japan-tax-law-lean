import JapanTaxLaw.LocalTax314_7ThreeInclusive

/-
# LocalTax314_7ThreeInclusiveSpec — independent spec for 地方税法 Num 314_7/6

Needle 「前項の規定により指定を取り消すときは、指定の取消しを受ける都道府県等について、三年以内」.
The implementation uses `years <= 3`; this independent spec states the
statutory INCLUSIVE boundary as `years <= 3`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax314_7ThreeInclusive

open JapanTaxLaw.TaxFinance

def specInScope (years : Nat) : Prop := years <= 3

theorem agree_scope (years : Nat) : inScope years ↔ specInScope years := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax314_7ThreeInclusive
