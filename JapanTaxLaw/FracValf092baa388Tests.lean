import JapanTaxLaw.FracValf092baa388Spec

namespace JapanTaxLaw.FracValf092baa388

example : applyFraction 0 = 0 := zero_base
example : applyFraction 2 = 1 := by decide
example : specApply 2 = applyFraction 2 := agree 2

end JapanTaxLaw.FracValf092baa388
