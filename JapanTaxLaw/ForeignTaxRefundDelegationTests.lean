import JapanTaxLaw.ForeignTaxRefundDelegation

namespace JapanTaxLaw.ForeignTaxRefundDelegationTests

open JapanTaxLaw.ForeignTaxRefundDelegation

example : refundCount 0 5 = 0 := by decide
example : refundCount 3 0 = 0 := by decide
example : refundCount 2 3 = 2 := by decide
example : refundCount 5 5 = 5 := by decide
example : refundCount 1 1 = 1 := by decide
example : refundAllowed 0 5 = false := by decide
example : refundAllowed 3 0 = false := by decide
example : refundAllowed 2 3 = true := by decide
example : refundAllowed 1 1 = true := by decide
example : refundCount 0 0 = 0 := by decide
example : refundAllowed 0 0 = false := by decide
example : refundCount 10 3 = 3 := by decide

end JapanTaxLaw.ForeignTaxRefundDelegationTests