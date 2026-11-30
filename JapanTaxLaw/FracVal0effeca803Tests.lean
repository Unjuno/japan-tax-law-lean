import JapanTaxLaw.FracVal0effeca803Spec

namespace JapanTaxLaw.FracVal0effeca803

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 7 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal0effeca803
