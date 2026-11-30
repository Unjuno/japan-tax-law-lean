import JapanTaxLaw.FracVal417d6fb282Spec

namespace JapanTaxLaw.FracVal417d6fb282

example : applyFraction 0 = 0 := zero_base
example : applyFraction 1000 = 416 := by decide
example : specApply 1000 = applyFraction 1000 := agree 1000

end JapanTaxLaw.FracVal417d6fb282
