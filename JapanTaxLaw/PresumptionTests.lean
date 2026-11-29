import JapanTaxLaw.PresumptionSpec

/-! Regression tests — presumption fills unknown, never overrides established facts. -/

namespace JapanTaxLaw.Presumption

open JapanTaxLaw

example : presume .unknown .yes = specPresume .unknown .yes := presume_agrees .unknown .yes
example : presume .no .yes = .no := by decide
example : presume .yes .no = .yes := by decide
example : presume (presume .unknown .yes) .yes = presume .unknown .yes :=
  presume_idempotent .unknown .yes

end JapanTaxLaw.Presumption
