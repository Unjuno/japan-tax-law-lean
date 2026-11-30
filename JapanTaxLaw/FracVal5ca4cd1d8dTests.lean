import JapanTaxLaw.FracVal5ca4cd1d8dSpec

namespace JapanTaxLaw.FracVal5ca4cd1d8d

example : applyFraction 0 = 0 := zero_base
example : applyFraction 1000 = 54 := by decide
example : specApply 1000 = applyFraction 1000 := agree 1000

end JapanTaxLaw.FracVal5ca4cd1d8d
