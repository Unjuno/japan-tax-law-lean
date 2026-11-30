import JapanTaxLaw.FracVal0a40461964Spec

namespace JapanTaxLaw.FracVal0a40461964

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 10 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal0a40461964
