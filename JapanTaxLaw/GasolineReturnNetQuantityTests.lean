import JapanTaxLaw.GasolineReturnNetQuantitySpec

namespace JapanTaxLaw.GasolineReturnNetQuantity

example : netQuantity 135 135 = 0 := by decide
example : netQuantity 0 1 = 0 := by decide
example : netQuantity 10000 135 + 135 = 10000 := by decide
example : netQuantity 1000 13 + 13 = 1000 := by decide

end JapanTaxLaw.GasolineReturnNetQuantity
