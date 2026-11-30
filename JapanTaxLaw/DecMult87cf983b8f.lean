import JapanTaxLaw.TaxFinance

/-! DIMENSION: base in the caller's unit (Nat); multiplier num/den dimensionless;
    result in the same unit (Nat). Domain: all Nat base values.
    Generated template for a statutory decimal multiplier. -/
namespace JapanTaxLaw.DecMult87cf983b8f

def multiplierNum : Nat := 8
def multiplierDen : Nat := 10

def applyMultiplier (base : Nat) : Nat := base * multiplierNum / multiplierDen

theorem positive_denominator : 0 < multiplierDen := by decide
theorem zero_base : applyMultiplier 0 = 0 := by decide

def statutoryConstants : List Nat := []

end JapanTaxLaw.DecMult87cf983b8f
