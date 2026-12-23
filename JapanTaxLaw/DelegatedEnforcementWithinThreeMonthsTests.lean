import JapanTaxLaw.DelegatedEnforcementWithinThreeMonthsSpec

/-
# DelegatedEnforcementWithinThreeMonthsTests

Kernel-decided boundary examples for 附則第一条（公布後三月以内の政令施行日）,
pinned to law 422AC1000000050 / revision
422AC1000000050_20110701_423AC0000000016.
Covers zero / threshold_below (2) / threshold_at (3) / threshold_above (4)
around the statutory literal 3, plus the delegation flag
(none / some 0 / some 12).
-/

namespace JapanTaxLaw.DelegatedEnforcementWithinThreeMonthsTests

open JapanTaxLaw.DelegatedEnforcementWithinThreeMonths

example : withinMonths 0 = true := by decide
example : withinMonths 2 = true := by decide
example : withinMonths 3 = true := by decide
example : withinMonths 4 = false := by decide
example : enforced none = false := by decide
example : enforced (some 0) = true := by decide
example : enforced (some 12) = true := by decide

end JapanTaxLaw.DelegatedEnforcementWithinThreeMonthsTests
