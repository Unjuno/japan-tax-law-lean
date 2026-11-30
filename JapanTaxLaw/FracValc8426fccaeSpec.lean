import JapanTaxLaw.FracValc8426fccae

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracValc8426fccae

def specApply (base : Nat) : Nat := base * 892 / 1000

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracValc8426fccae
