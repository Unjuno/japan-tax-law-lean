import JapanTaxLaw.ConsumptionTaxReformFairTransfer
import JapanTaxLaw.ConsumptionTaxReformFairTransferSpec

namespace JapanTaxLaw.ConsumptionTaxReformFairTransfer

example : measuresSatisfyCondition allTrue = true := by decide
example : measuresSatisfyCondition noDisruptionFalse = false := by decide
example : measuresSatisfyCondition understandFalse = false := by decide
example : measuresSatisfyCondition includeListedFalse = false := by decide
example : measuresSatisfyCondition strongerFalse = false := by decide
example : measuresSatisfyCondition allTrue = specMeasuresSatisfyCondition allTrue := agreeMeasuresSatisfyCondition allTrue
example : measuresSatisfyCondition noDisruptionFalse = specMeasuresSatisfyCondition noDisruptionFalse := agreeMeasuresSatisfyCondition noDisruptionFalse
example : measuresSatisfyCondition understandFalse = specMeasuresSatisfyCondition understandFalse := agreeMeasuresSatisfyCondition understandFalse
example : measuresSatisfyCondition includeListedFalse = specMeasuresSatisfyCondition includeListedFalse := agreeMeasuresSatisfyCondition includeListedFalse
example : measuresSatisfyCondition strongerFalse = specMeasuresSatisfyCondition strongerFalse := agreeMeasuresSatisfyCondition strongerFalse

end JapanTaxLaw.ConsumptionTaxReformFairTransfer
