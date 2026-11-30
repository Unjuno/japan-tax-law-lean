import JapanTaxLaw.FracValbfab1129de

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracValbfab1129de

def specApply (base : Nat) : Nat := base * 115 / 1000

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracValbfab1129de
