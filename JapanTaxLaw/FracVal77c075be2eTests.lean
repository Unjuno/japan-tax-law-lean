import JapanTaxLaw.FracVal77c075be2eSpec

namespace JapanTaxLaw.FracVal77c075be2e

example : applyFraction 0 = 0 := zero_base
example : applyFraction 5 = 1 := by decide
example : specApply 5 = applyFraction 5 := agree 5

end JapanTaxLaw.FracVal77c075be2e
