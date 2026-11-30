import JapanTaxLaw.FracVal547d330a78Spec

namespace JapanTaxLaw.FracVal547d330a78

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 15 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal547d330a78
