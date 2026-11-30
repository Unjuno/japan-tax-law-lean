import JapanTaxLaw.FracVal14542370e5Spec

namespace JapanTaxLaw.FracVal14542370e5

example : applyFraction 0 = 0 := zero_base
example : applyFraction 2 = 1 := by decide
example : specApply 2 = applyFraction 2 := agree 2

end JapanTaxLaw.FracVal14542370e5
