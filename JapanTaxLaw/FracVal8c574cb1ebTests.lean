import JapanTaxLaw.FracVal8c574cb1ebSpec

namespace JapanTaxLaw.FracVal8c574cb1eb

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 55 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal8c574cb1eb
