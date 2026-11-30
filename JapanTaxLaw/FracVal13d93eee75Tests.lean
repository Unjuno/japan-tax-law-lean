import JapanTaxLaw.FracVal13d93eee75Spec

namespace JapanTaxLaw.FracVal13d93eee75

example : applyFraction 0 = 0 := zero_base
example : applyFraction 2 = 1 := by decide
example : specApply 2 = applyFraction 2 := agree 2

end JapanTaxLaw.FracVal13d93eee75
