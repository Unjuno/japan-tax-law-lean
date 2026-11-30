import JapanTaxLaw.FracVal95bc2c1572Spec

namespace JapanTaxLaw.FracVal95bc2c1572

example : applyFraction 0 = 0 := zero_base
example : applyFraction 22 = 10 := by decide
example : specApply 22 = applyFraction 22 := agree 22

end JapanTaxLaw.FracVal95bc2c1572
