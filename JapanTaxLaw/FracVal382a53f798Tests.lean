import JapanTaxLaw.FracVal382a53f798Spec

namespace JapanTaxLaw.FracVal382a53f798

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 6 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal382a53f798
