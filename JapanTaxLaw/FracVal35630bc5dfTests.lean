import JapanTaxLaw.FracVal35630bc5dfSpec

namespace JapanTaxLaw.FracVal35630bc5df

example : applyFraction 0 = 0 := zero_base
example : applyFraction 57 = 33 := by decide
example : specApply 57 = applyFraction 57 := agree 57

end JapanTaxLaw.FracVal35630bc5df
