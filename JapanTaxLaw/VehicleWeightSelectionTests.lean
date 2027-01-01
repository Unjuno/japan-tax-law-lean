import JapanTaxLaw.VehicleWeightSelection

namespace JapanTaxLaw.VehicleWeightSelectionTests

open JapanTaxLaw.VehicleWeightSelection

example : selectHeaviest [] = 0 := by decide
example : selectHeaviest [0] = 0 := by decide
example : selectHeaviest [5] = 5 := by decide
example : selectHeaviest [3, 7] = 7 := by decide
example : selectHeaviest [7, 3] = 7 := by decide
example : selectHeaviest [1, 2, 3] = 3 := by decide
example : selectHeaviest [10, 20, 5] = 20 := by decide
example : hasMultiple [] = false := by decide
example : hasMultiple [5] = false := by decide
example : hasMultiple [3, 7] = true := by decide
example : countWeights [] = 0 := by decide
example : countWeights [1, 2, 3] = 3 := by decide

end JapanTaxLaw.VehicleWeightSelectionTests
