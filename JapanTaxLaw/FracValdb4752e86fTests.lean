import JapanTaxLaw.FracValdb4752e86fSpec

namespace JapanTaxLaw.FracValdb4752e86f

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 15 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracValdb4752e86f
