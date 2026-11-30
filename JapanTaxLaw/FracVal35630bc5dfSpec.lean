import JapanTaxLaw.FracVal35630bc5df

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal35630bc5df

def specApply (base : Nat) : Nat := base * 33 / 57

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal35630bc5df
