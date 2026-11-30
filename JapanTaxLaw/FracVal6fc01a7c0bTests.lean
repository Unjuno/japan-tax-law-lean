import JapanTaxLaw.FracVal6fc01a7c0bSpec

namespace JapanTaxLaw.FracVal6fc01a7c0b

example : applyFraction 0 = 0 := zero_base
example : applyFraction 17 = 10 := by decide
example : specApply 17 = applyFraction 17 := agree 17

end JapanTaxLaw.FracVal6fc01a7c0b
