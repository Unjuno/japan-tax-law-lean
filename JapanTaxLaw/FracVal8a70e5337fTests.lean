import JapanTaxLaw.FracVal8a70e5337fSpec

namespace JapanTaxLaw.FracVal8a70e5337f

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 150 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal8a70e5337f
