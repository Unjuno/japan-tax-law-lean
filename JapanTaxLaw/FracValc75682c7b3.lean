import JapanTaxLaw.TaxFinance

/-! DIMENSION: base in the caller's unit (Nat); fraction num/den dimensionless;
    result in the same unit (Nat). Domain: all Nat base values. -/
namespace JapanTaxLaw.FracValc75682c7b3

def fractionNum : Nat := 892
def fractionDen : Nat := 1000

def applyFraction (base : Nat) : Nat := base * fractionNum / fractionDen

theorem positive_denominator : 0 < fractionDen := by decide
theorem zero_base : applyFraction 0 = 0 := by decide

def statutoryConstants : List Nat := [892, 1000]

end JapanTaxLaw.FracValc75682c7b3
