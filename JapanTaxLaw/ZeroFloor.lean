import JapanTaxLaw.TaxFinance

/-!
# ZeroFloor — 零を下回る場合に零とする規定

Pinned provisions state: 「当該額が零を下回る場合には、零とする」,
「負数となるときは、当該数を零とする」. The underlying amount may be
negative before the floor is applied, so the input is an `Int` (yen).
`clampZero` returns the larger of the amount and zero. The computation of
the amount itself is caller-established and NOT MODELLED. Not legal advice.
-/

namespace JapanTaxLaw.ZeroFloor

def clampZero (x : Int) : Int := max 0 x

example : clampZero (-5) = 0 := by decide
example : clampZero 0 = 0 := by decide
example : clampZero 7 = 7 := by decide

end JapanTaxLaw.ZeroFloor
