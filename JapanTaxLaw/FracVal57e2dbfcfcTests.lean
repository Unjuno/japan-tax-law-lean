import JapanTaxLaw.FracVal57e2dbfcfcSpec

namespace JapanTaxLaw.FracVal57e2dbfcfc

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 80 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal57e2dbfcfc
