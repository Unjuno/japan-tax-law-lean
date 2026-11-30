import JapanTaxLaw.FracVal53af04ee43Spec

namespace JapanTaxLaw.FracVal53af04ee43

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 40 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal53af04ee43
