import JapanTaxLaw.FracVal92633802aeSpec

namespace JapanTaxLaw.FracVal92633802ae

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 90 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal92633802ae
