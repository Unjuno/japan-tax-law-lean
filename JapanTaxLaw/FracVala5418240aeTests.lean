import JapanTaxLaw.FracVala5418240aeSpec

namespace JapanTaxLaw.FracVala5418240ae

example : applyFraction 0 = 0 := zero_base
example : applyFraction 21 = 10 := by decide
example : specApply 21 = applyFraction 21 := agree 21

end JapanTaxLaw.FracVala5418240ae
