import JapanTaxLaw.FracVal94d91b3d8dSpec

namespace JapanTaxLaw.FracVal94d91b3d8d

example : applyFraction 0 = 0 := zero_base
example : applyFraction 10 = 5 := by decide
example : specApply 10 = applyFraction 10 := agree 10

end JapanTaxLaw.FracVal94d91b3d8d
