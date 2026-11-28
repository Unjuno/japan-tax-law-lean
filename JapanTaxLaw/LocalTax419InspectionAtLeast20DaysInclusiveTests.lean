import JapanTaxLaw.LocalTax419InspectionAtLeast20DaysInclusiveSpec

/- Kernel-decided boundary checks for 「市町村長は、第四項の規定によつて、土地価格等縦覧帳簿又は家屋価格等縦覧帳簿を作成した場合においては、その作成の日から二十日以上の期間、その指定する場所において、当該土地価格等縦覧帳簿若しくはその写し（当該土地価格等縦覧帳簿の作成が前項の規定により電磁的記録の作成をもつて行われている場合にあつては、当該土地価格等縦覧帳簿に記録をされている事項を記載した書類。次項において同じ。）を当該市町村内に所在する土地に対して課する固定資産税の納税者の縦覧に供し、又は家屋価格等縦覧帳簿若しく」. -/
namespace JapanTaxLaw.LocalTax419InspectionAtLeast20DaysInclusive

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = false := by decide  -- zero
example : inScopeBool 1 = false := by decide  -- small_input
example : inScopeBool 19 = false := by decide  -- threshold_below
example : inScopeBool 20 = true := by decide  -- threshold_at (inclusive)
example : inScopeBool 21 = true := by decide  -- threshold_above
example : ¬ inScope 0 := by unfold inScope; decide  -- zero (Prop)
example : inScope 20 := by unfold inScope; decide  -- threshold_at (inclusive, Prop)
example : ¬ inScope 19 := by unfold inScope; decide  -- outside (Prop)
example : inScope 20 ↔ specInScope 20 := agree_scope 20
example (days : Nat) : inScope days ↔ specInScope days := agree_scope days

end JapanTaxLaw.LocalTax419InspectionAtLeast20DaysInclusive
