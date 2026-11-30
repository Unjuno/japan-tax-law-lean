import JapanTaxLaw.FracVal8ba9f54996Spec

namespace JapanTaxLaw.FracVal8ba9f54996

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 70 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal8ba9f54996
