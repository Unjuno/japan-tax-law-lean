import JapanTaxLaw.FracVal6fa34f7614Spec

namespace JapanTaxLaw.FracVal6fa34f7614

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 75 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal6fa34f7614
