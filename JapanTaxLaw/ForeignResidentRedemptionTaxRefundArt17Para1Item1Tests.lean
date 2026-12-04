import JapanTaxLaw.ForeignResidentRedemptionTaxRefundArt17Para1Item1
import JapanTaxLaw.ForeignResidentRedemptionTaxRefundArt17Para1Item1Spec

namespace JapanTaxLaw.ForeignResidentRedemptionTaxRefundArt17Para1Item1

-- Full and half ownership periods.
example : refundAmount 1000 2000 1 = 800 := by decide
example : refundAmount 1000 2000 (1 / 2 : Rat) = 400 := by decide
-- Exact zero ratio and a potentially negative algebraic result.
example : refundAmount 1000 2000 0 = 0 := by decide
example : refundAmount 100 2000 1 = -100 := by decide
example : specRefundAmount 100 2000 1 = -100 := by decide
#check implementation_agrees_with_spec

end JapanTaxLaw.ForeignResidentRedemptionTaxRefundArt17Para1Item1
