import JapanTaxLaw.FracValad8ee8f326Spec

namespace JapanTaxLaw.FracValad8ee8f326

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 45 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracValad8ee8f326
