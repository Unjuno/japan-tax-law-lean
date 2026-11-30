import JapanTaxLaw.FracVal6e3ab739d9Spec

namespace JapanTaxLaw.FracVal6e3ab739d9

example : applyFraction 0 = 0 := zero_base
example : applyFraction 2 = 1 := by decide
example : specApply 2 = applyFraction 2 := agree 2

end JapanTaxLaw.FracVal6e3ab739d9
