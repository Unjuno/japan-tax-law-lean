import JapanTaxLaw.FracValb8ff6876cbSpec

namespace JapanTaxLaw.FracValb8ff6876cb

example : applyFraction 0 = 0 := zero_base
example : applyFraction 10 = 1 := by decide
example : specApply 10 = applyFraction 10 := agree 10

end JapanTaxLaw.FracValb8ff6876cb
