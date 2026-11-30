import JapanTaxLaw.FracVal125da2990dSpec

namespace JapanTaxLaw.FracVal125da2990d

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 7 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal125da2990d
