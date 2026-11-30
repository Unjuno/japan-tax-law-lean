import JapanTaxLaw.TaxFinance

/-! DIMENSION: base in the caller's unit (Nat); fraction num/den dimensionless;
    result in the same unit (Nat). Domain: all Nat base values. -/
namespace JapanTaxLaw.FracVala7c3f99ead

def fractionNum : Nat := 10
def fractionDen : Nat := 100

def applyFraction (base : Nat) : Nat := base * fractionNum / fractionDen

theorem positive_denominator : 0 < fractionDen := by decide
theorem zero_base : applyFraction 0 = 0 := by decide

def statutoryConstants : List Nat := [10, 100]

end JapanTaxLaw.FracVala7c3f99ead
