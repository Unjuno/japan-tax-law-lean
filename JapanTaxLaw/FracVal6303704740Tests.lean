import JapanTaxLaw.FracVal6303704740Spec

namespace JapanTaxLaw.FracVal6303704740

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 20 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal6303704740
