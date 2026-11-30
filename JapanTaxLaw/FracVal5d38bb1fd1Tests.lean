import JapanTaxLaw.FracVal5d38bb1fd1Spec

namespace JapanTaxLaw.FracVal5d38bb1fd1

example : applyFraction 0 = 0 := zero_base
example : applyFraction 4 = 3 := by decide
example : specApply 4 = applyFraction 4 := agree 4

end JapanTaxLaw.FracVal5d38bb1fd1
