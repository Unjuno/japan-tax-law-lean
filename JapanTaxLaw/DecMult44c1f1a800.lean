import JapanTaxLaw.TaxFinance

/-! DIMENSION: base in the caller's unit (Nat); multiplier num/den dimensionless;
    result in the same unit (Nat). Domain: all Nat base values.
    Generated template for a statutory decimal multiplier. -/
namespace JapanTaxLaw.DecMult44c1f1a800

def multiplierNum : Nat := 21
def multiplierDen : Nat := 10

def applyMultiplier (base : Nat) : Nat := base * multiplierNum / multiplierDen

theorem positive_denominator : 0 < multiplierDen := by decide
theorem zero_base : applyMultiplier 0 = 0 := by decide

def statutoryConstants : List Nat := [2, 100]

end JapanTaxLaw.DecMult44c1f1a800
