import JapanTaxLaw.FracVal28df1aafb9Spec

namespace JapanTaxLaw.FracVal28df1aafb9

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 20 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal28df1aafb9
