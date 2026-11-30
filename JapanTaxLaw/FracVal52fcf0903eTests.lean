import JapanTaxLaw.FracVal52fcf0903eSpec

namespace JapanTaxLaw.FracVal52fcf0903e

example : applyFraction 0 = 0 := zero_base
example : applyFraction 6 = 5 := by decide
example : specApply 6 = applyFraction 6 := agree 6

end JapanTaxLaw.FracVal52fcf0903e
