import JapanTaxLaw.FracVal767cbafabfSpec

namespace JapanTaxLaw.FracVal767cbafabf

example : applyFraction 0 = 0 := zero_base
example : applyFraction 70 = 20 := by decide
example : specApply 70 = applyFraction 70 := agree 70

end JapanTaxLaw.FracVal767cbafabf
