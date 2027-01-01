import JapanTaxLaw.FixedAssetEvalEnforcementDateExact
import JapanTaxLaw.FixedAssetEvalEnforcementDateExactSpec

/-! Exact boundary tests for the pinned 1982-04-01 commencement date. -/

namespace JapanTaxLaw.FixedAssetEvalEnforcementDateExact

example : inForce (1981, 12, 31) = false := by decide
example : inForce (1982, 3, 31) = false := by decide
example : inForce (1982, 4, 1) = true := by decide
example : inForce (1982, 4, 2) = true := by decide
example : inForce (2030, 1, 1) = true := by decide

example : inForce (1982, 3, 31) =
    JapanTaxLaw.FixedAssetEvalEnforcementDateExactSpec.specInForce (1982, 3, 31) := by decide
example : inForce (1982, 4, 1) =
    JapanTaxLaw.FixedAssetEvalEnforcementDateExactSpec.specInForce (1982, 4, 1) := by decide
example : inForce (1982, 4, 2) =
    JapanTaxLaw.FixedAssetEvalEnforcementDateExactSpec.specInForce (1982, 4, 2) := by decide
example : inForce (2000, 1, 1) =
    JapanTaxLaw.FixedAssetEvalEnforcementDateExactSpec.specInForce (2000, 1, 1) := by decide

end JapanTaxLaw.FixedAssetEvalEnforcementDateExact
