import JapanTaxLaw.FracVal97fd491689Spec

namespace JapanTaxLaw.FracVal97fd491689

example : applyFraction 0 = 0 := zero_base
example : applyFraction 2 = 1 := by decide
example : specApply 2 = applyFraction 2 := agree 2

end JapanTaxLaw.FracVal97fd491689
