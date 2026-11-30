import JapanTaxLaw.TaxFinance

/-! DIMENSION: base in the caller's unit (Nat); fraction num/den dimensionless;
    result in the same unit (Nat). Domain: all Nat base values. -/
namespace JapanTaxLaw.FracVal995352b88a

def fractionNum : Nat := 23
def fractionDen : Nat := 67

def applyFraction (base : Nat) : Nat := base * fractionNum / fractionDen

theorem positive_denominator : 0 < fractionDen := by decide
theorem zero_base : applyFraction 0 = 0 := by decide

def statutoryConstants : List Nat := [23, 67]

end JapanTaxLaw.FracVal995352b88a
