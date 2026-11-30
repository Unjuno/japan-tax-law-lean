import JapanTaxLaw.TaxFinance

/-! DIMENSION: base in the caller's unit (Nat); multiplier num/den dimensionless;
    result in the same unit (Nat). Domain: all Nat base values.
    Generated template for a statutory decimal multiplier. -/
namespace JapanTaxLaw.DecMultc961763d62

def multiplierNum : Nat := 375
def multiplierDen : Nat := 1000

def applyMultiplier (base : Nat) : Nat := base * multiplierNum / multiplierDen

theorem positive_denominator : 0 < multiplierDen := by decide
theorem zero_base : applyMultiplier 0 = 0 := by decide

def statutoryConstants : List Nat := [11, 12, 100]

end JapanTaxLaw.DecMultc961763d62
