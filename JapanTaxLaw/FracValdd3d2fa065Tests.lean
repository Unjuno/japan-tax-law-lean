import JapanTaxLaw.FracValdd3d2fa065Spec

namespace JapanTaxLaw.FracValdd3d2fa065

example : applyFraction 0 = 0 := zero_base
example : applyFraction 22 = 10 := by decide
example : specApply 22 = applyFraction 22 := agree 22

end JapanTaxLaw.FracValdd3d2fa065
