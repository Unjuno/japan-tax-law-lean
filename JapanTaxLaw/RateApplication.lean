import JapanTaxLaw.PeriodAllocationSpec

/-!
# RateApplication — 863 の 割合を乗じて得た金額 規定

Pinned provisions apply a rate to a base amount:
「当該期間に、年七・三パーセントの割合を乗じて算出した金額」,
「イに掲げる価額にロに掲げる割合を乗じて計算した金額」.
`scaled base num den` computes `base * num / den` by reusing the kernel-proved
`perUnit` quotient. `base`, `num`, `den` and any separately specified rounding
are caller-established and NOT MODELLED. `den > 0` is required.
Not legal advice.
-/

namespace JapanTaxLaw.RateApplication

open JapanTaxLaw.PeriodAllocation

def scaled (base num den : Nat) : Nat := perUnit (base * num) den

example : scaled 1000 5 100 = 50 := by decide
example : scaled 1000 73 1000 = 73 := by decide

end JapanTaxLaw.RateApplication
