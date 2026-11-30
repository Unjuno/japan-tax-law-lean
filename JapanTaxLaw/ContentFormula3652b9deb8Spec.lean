import JapanTaxLaw.ContentFormula3652b9deb8

/-! Independent restatement using a plain (numerator, denominator) pair,
    without TaxRate. Agreement is universal over every base amount. -/
namespace JapanTaxLaw.ContentFormula3652b9deb8

open JapanTaxLaw.TaxFinance

def specFraction : Nat × Nat := (30, 100)

def specAmount (base : Nat) : Nat :=
  base * specFraction.1 / specFraction.2

theorem agree_spec_impl (base : Nat) : specAmount base = amount base := by
  simp [specAmount, specFraction, amount, rate, TaxRate.applyFloor]

end JapanTaxLaw.ContentFormula3652b9deb8
