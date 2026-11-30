import JapanTaxLaw.FracVal07975e372fSpec

namespace JapanTaxLaw.FracVal07975e372f

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 57 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal07975e372f
