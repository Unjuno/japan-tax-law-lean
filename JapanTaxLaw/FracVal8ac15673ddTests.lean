import JapanTaxLaw.FracVal8ac15673ddSpec

namespace JapanTaxLaw.FracVal8ac15673dd

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 20 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal8ac15673dd
