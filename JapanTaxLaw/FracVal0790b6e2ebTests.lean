import JapanTaxLaw.FracVal0790b6e2ebSpec

namespace JapanTaxLaw.FracVal0790b6e2eb

example : applyFraction 0 = 0 := zero_base
example : applyFraction 2 = 1 := by decide
example : specApply 2 = applyFraction 2 := agree 2

end JapanTaxLaw.FracVal0790b6e2eb
