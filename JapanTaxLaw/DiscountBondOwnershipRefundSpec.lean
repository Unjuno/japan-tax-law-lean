import JapanTaxLaw.DiscountBondOwnershipRefund

/-! Independent arithmetic restatement for the Article 17(1)(1) slice.
The statutory phrase is “源泉徴収による所得税の額 × 所有期間割合” less
“償還差益 × 所有期間割合 × 10%”. Eligibility, ratio derivation and rounding
are not part of this arithmetic model. -/

namespace JapanTaxLaw.DiscountBondOwnershipRefund

def specTaxBaseNumerator (withheld : Nat) (fraction : OwnershipFraction) : Nat :=
  10 * (withheld * fraction.numerator)

def specPeriodGainNumerator (gain : Nat) (fraction : OwnershipFraction) : Nat :=
  gain * fraction.numerator

def specRefund (withheld gain : Nat) (fraction : OwnershipFraction) : ExactAmount :=
  { numerator := Int.ofNat (specTaxBaseNumerator withheld fraction) -
      Int.ofNat (specPeriodGainNumerator gain fraction)
    denominator := 10 * fraction.denominator }

theorem implementation_matches_independent_spec
    (withheld gain : Nat) (fraction : OwnershipFraction) :
    reducedRateRefund withheld gain fraction = specRefund withheld gain fraction := by
  rfl

end JapanTaxLaw.DiscountBondOwnershipRefund
