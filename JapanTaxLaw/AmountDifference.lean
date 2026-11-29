import JapanTaxLaw.TaxFinance

/-!
# AmountDifference — 差額（二金額の差）

Pinned provisions compute a difference between two amounts: 「正常価格と
不当廉売価格との差額に相当する額」, 「課税価格と五〇〇円との差額」,
「基準輸入価格と課税価格との差額」.
`difference a b` is the non-negative difference. Which operand is the larger,
and any rate or cap applied to the result, are caller-established and NOT MODELLED.
Not legal advice.
-/

namespace JapanTaxLaw.AmountDifference

def difference (a b : Nat) : Nat := if b ≤ a then a - b else b - a

example : difference 500 485 = 15 := by decide
example : difference 485 500 = 15 := by decide
example : difference 500 500 = 0 := by decide

end JapanTaxLaw.AmountDifference
