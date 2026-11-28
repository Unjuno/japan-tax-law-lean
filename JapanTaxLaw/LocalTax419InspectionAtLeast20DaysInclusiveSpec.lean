import JapanTaxLaw.LocalTax419InspectionAtLeast20DaysInclusive

/-
# LocalTax419InspectionAtLeast20DaysInclusiveSpec — independent spec for 地方税法 Num 419/6

Needle 「市町村長は、第四項の規定によつて、土地価格等縦覧帳簿又は家屋価格等縦覧帳簿を作成した場合においては、その作成の日から二十日以上の期間、その指定する場所において、当該土地価格等縦覧帳簿若しくはその写し（当該土地価格等縦覧帳簿の作成が前項の規定により電磁的記録の作成をもつて行われている場合にあつては、当該土地価格等縦覧帳簿に記録をされている事項を記載した書類。次項において同じ。）を当該市町村内に所在する土地に対して課する固定資産税の納税者の縦覧に供し、又は家屋価格等縦覧帳簿若しく」.
The implementation uses `20 <= days`; this independent spec states the
statutory INCLUSIVE boundary as `20 <= days`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax419InspectionAtLeast20DaysInclusive

open JapanTaxLaw.TaxFinance

def specInScope (days : Nat) : Prop := 20 <= days

theorem agree_scope (days : Nat) : inScope days ↔ specInScope days := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax419InspectionAtLeast20DaysInclusive
