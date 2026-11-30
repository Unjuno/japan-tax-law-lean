import JapanTaxLaw.FracVal6643ad8143Spec

namespace JapanTaxLaw.FracVal6643ad8143

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 20 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal6643ad8143
