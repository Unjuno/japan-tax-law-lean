import JapanTaxLaw.FracVal07088dcf8eSpec

namespace JapanTaxLaw.FracVal07088dcf8e

example : applyFraction 0 = 0 := zero_base
example : applyFraction 1000 = 946 := by decide
example : specApply 1000 = applyFraction 1000 := agree 1000

end JapanTaxLaw.FracVal07088dcf8e
