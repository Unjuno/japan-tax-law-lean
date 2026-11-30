import JapanTaxLaw.FracVal9a466f67ccSpec

namespace JapanTaxLaw.FracVal9a466f67cc

example : applyFraction 0 = 0 := zero_base
example : applyFraction 10 = 1 := by decide
example : specApply 10 = applyFraction 10 := agree 10

end JapanTaxLaw.FracVal9a466f67cc
