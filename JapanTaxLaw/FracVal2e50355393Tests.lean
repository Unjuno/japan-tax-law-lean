import JapanTaxLaw.FracVal2e50355393Spec

namespace JapanTaxLaw.FracVal2e50355393

example : applyFraction 0 = 0 := zero_base
example : applyFraction 22 = 10 := by decide
example : specApply 22 = applyFraction 22 := agree 22

end JapanTaxLaw.FracVal2e50355393
