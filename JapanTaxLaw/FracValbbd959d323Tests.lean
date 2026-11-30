import JapanTaxLaw.FracValbbd959d323Spec

namespace JapanTaxLaw.FracValbbd959d323

example : applyFraction 0 = 0 := zero_base
example : applyFraction 10 = 8 := by decide
example : specApply 10 = applyFraction 10 := agree 10

end JapanTaxLaw.FracValbbd959d323
