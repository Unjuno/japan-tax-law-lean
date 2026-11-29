import JapanTaxLaw.RateApplication

/-! Independent relational spec inherited from perUnit: the quotient is the
    unique q with den*q <= base*num < den*(q+1). Plus identity/zero laws. -/

namespace JapanTaxLaw.RateApplication

open JapanTaxLaw.PeriodAllocation

theorem scaled_satisfies (base num den : Nat) (hd : 0 < den) :
    PerUnitSpec (base * num) den (scaled base num den) := by
  unfold scaled
  exact perUnit_satisfies (base * num) den hd

theorem scaled_unique (base num den q : Nat) (hd : 0 < den)
    (hq : PerUnitSpec (base * num) den q) : q = scaled base num den := by
  unfold scaled
  exact perUnit_unique (base * num) den q hd hq

theorem scaled_zero (base den : Nat) : scaled base 0 den = 0 := by
  unfold scaled perUnit
  simp

theorem scaled_identity (base den : Nat) (hd : 0 < den) :
    scaled base den den = base := by
  unfold scaled perUnit
  exact Nat.mul_div_left base hd

end JapanTaxLaw.RateApplication
