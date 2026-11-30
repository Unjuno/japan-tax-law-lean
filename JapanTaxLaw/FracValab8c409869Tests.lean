import JapanTaxLaw.FracValab8c409869Spec

namespace JapanTaxLaw.FracValab8c409869

example : applyFraction 0 = 0 := zero_base
example : applyFraction 2 = 1 := by decide
example : specApply 2 = applyFraction 2 := agree 2

end JapanTaxLaw.FracValab8c409869
