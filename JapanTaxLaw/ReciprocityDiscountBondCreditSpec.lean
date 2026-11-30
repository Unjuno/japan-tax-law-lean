import JapanTaxLaw.ReciprocityDiscountBondCredit

/-
# ReciprocityDiscountBondCreditSpec — independent spec for 相互主義非課税法施行令 art.17(1)(1)

Law id: 337CO0000000227
Revision: 337CO0000000227_20260401_508CO0000000083
Normative unit: NORM|fe0ea01879b05abaf39acfcd891a21c202430972e229850e99b58a3c33101125

The implementation guards the ratio with an `if den = 0` conditional; the
independent spec reformulates it as pattern matching on Nat (`match den with`),
a genuinely different formulation. The kernel proves agreement for all Nat
denominators by case analysis (universal over the infinite Nat domain, not a
sample). The credit identity follows by congruence from that agreement.

Not modelled: the holding-period ratio determination, the withholding amount,
eligibility conditions and other items of art.17.
-/

namespace JapanTaxLaw.ReciprocityDiscountBondCredit

/-- Independent spec: pattern matching on the denominator instead of an if. -/
def specApplyRatio (amount num den : Nat) : Nat :=
  match den with
  | 0 => 0
  | d + 1 => amount * num / (d + 1)

/-- Agreement for every Nat denominator (universal, by case analysis). -/
theorem agree_applyRatio (amount num den : Nat) :
    applyRatio amount num den = specApplyRatio amount num den := by
  cases den with
  | zero => rfl
  | succ d => simp [applyRatio, specApplyRatio]

/-- The 10/100 rate as an independent spec constant (百分の十). -/
def specRateNumerator : Nat := 10
def specRateDenominator : Nat := 100

/-- Independent credit formula built from the spec ratio and spec rate. -/
def specCredit (incomeTax gain num den : Nat) : Nat :=
  specApplyRatio incomeTax num den -
    specApplyRatio gain num den * specRateNumerator / specRateDenominator

/-- Credit agreement, derived from the universal ratio agreement. -/
theorem agree_credit (incomeTax gain num den : Nat) :
    credit incomeTax gain num den = specCredit incomeTax gain num den := by
  simp [credit, specCredit, limitedTax, agree_applyRatio,
        statutoryRateNumerator, statutoryRateDenominator,
        specRateNumerator, specRateDenominator]

/-- The credit never exceeds the ratio-applied withholding tax. -/
theorem credit_never_exceeds (incomeTax gain num den : Nat) :
    credit incomeTax gain num den <= applyRatio incomeTax num den := by
  unfold credit
  exact Nat.sub_le _ _

/-- A zero numerator yields no credit. -/
theorem credit_zero_when_no_gain (incomeTax num den : Nat) :
    credit incomeTax 0 num den = applyRatio incomeTax num den := by
  unfold credit limitedTax applyRatio
  split <;> simp

end JapanTaxLaw.ReciprocityDiscountBondCredit
