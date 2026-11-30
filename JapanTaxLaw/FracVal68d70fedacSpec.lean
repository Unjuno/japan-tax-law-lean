import JapanTaxLaw.FracVal68d70fedac

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal68d70fedac

def specApply (base : Nat) : Nat := base * 20 / 70

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal68d70fedac
