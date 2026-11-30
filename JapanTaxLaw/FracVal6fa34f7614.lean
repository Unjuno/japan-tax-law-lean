import JapanTaxLaw.TaxFinance

/-! DIMENSION: base in the caller's unit (Nat); fraction num/den dimensionless;
    result in the same unit (Nat). Domain: all Nat base values. -/
namespace JapanTaxLaw.FracVal6fa34f7614

def fractionNum : Nat := 75
def fractionDen : Nat := 100

def applyFraction (base : Nat) : Nat := base * fractionNum / fractionDen

theorem positive_denominator : 0 < fractionDen := by decide
theorem zero_base : applyFraction 0 = 0 := by decide

def statutoryConstants : List Nat := [75, 100]

end JapanTaxLaw.FracVal6fa34f7614
