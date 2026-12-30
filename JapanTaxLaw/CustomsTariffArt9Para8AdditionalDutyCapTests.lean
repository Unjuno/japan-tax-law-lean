import JapanTaxLaw.CustomsTariffArt9Para8AdditionalDutyCap
import JapanTaxLaw.CustomsTariffArt9Para8AdditionalDutyCapSpec

namespace JapanTaxLaw.CustomsTariffArt9Para8AdditionalDutyCap

theorem implementation_agrees_with_independent_spec
    (extra taxable wholesale ordinary : Nat) :
    withinResidualCap extra taxable wholesale ordinary ↔
      specAdditionalDutyAllowed extra taxable wholesale ordinary := by
  unfold withinResidualCap specAdditionalDutyAllowed
  simp [Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]

-- With a ¥100 price difference and ¥70 ordinary duty, the exact residual is ¥30.
example : capResidual 1000 900 70 = 30 := by
  unfold capResidual
  omega
example : withinResidualCap 30 1000 900 70 := by
  unfold withinResidualCap
  omega
example : ¬ withinResidualCap 31 1000 900 70 := by
  unfold withinResidualCap
  omega

-- A zero residual admits only zero additional duty.
example : capResidual 1 0 1 = 0 := by decide
example : withinResidualCap 0 1000 900 100 := by
  unfold withinResidualCap
  omega
example : ¬ withinResidualCap 1 1000 900 100 := by
  unfold withinResidualCap
  omega

-- A negative residual is preserved: even zero does not satisfy the inequality.
example : capResidual 1000 950 70 = -20 := by
  unfold capResidual
  omega
example : ¬ withinResidualCap 0 1000 950 70 := by
  unfold withinResidualCap
  omega

example (extra taxable wholesale ordinary : Nat) :
    withinResidualCap extra taxable wholesale ordinary ↔
      specAdditionalDutyAllowed extra taxable wholesale ordinary := by
  exact implementation_agrees_with_independent_spec extra taxable wholesale ordinary

end JapanTaxLaw.CustomsTariffArt9Para8AdditionalDutyCap
