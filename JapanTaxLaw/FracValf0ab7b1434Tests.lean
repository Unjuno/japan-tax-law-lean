import JapanTaxLaw.FracValf0ab7b1434Spec

namespace JapanTaxLaw.FracValf0ab7b1434

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 20 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracValf0ab7b1434
