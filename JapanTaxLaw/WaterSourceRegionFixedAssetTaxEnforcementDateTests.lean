import JapanTaxLaw.WaterSourceRegionFixedAssetTaxEnforcementDate

/-!
# WaterSourceRegionFixedAssetTaxEnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 407M50000008013 / revision 407M50000008013_20190401_431M60000008044.
平成29年=2017、施行日 2017-04-01。
-/

namespace JapanTaxLaw.WaterSourceRegionFixedAssetTaxEnforcementDate

example : heiseiToSeireki 29 = 2017 := by decide
example : enforcementDate = (2017, 4, 1) := by decide
example : inForce (2017, 3, 31) = false := by decide
example : inForce (2017, 4, 1) = true := by decide

end JapanTaxLaw.WaterSourceRegionFixedAssetTaxEnforcementDate
