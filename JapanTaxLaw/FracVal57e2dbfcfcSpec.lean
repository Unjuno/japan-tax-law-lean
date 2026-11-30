import JapanTaxLaw.FracVal57e2dbfcfc

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal57e2dbfcfc

def specApply (base : Nat) : Nat := base * 80 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal57e2dbfcfc
