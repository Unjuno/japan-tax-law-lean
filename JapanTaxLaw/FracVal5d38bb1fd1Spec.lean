import JapanTaxLaw.FracVal5d38bb1fd1

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal5d38bb1fd1

def specApply (base : Nat) : Nat := base * 3 / 4

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal5d38bb1fd1
