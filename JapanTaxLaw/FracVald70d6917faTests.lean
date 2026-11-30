import JapanTaxLaw.FracVald70d6917faSpec

namespace JapanTaxLaw.FracVald70d6917fa

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 20 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVald70d6917fa
