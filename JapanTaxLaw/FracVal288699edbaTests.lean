import JapanTaxLaw.FracVal288699edbaSpec

namespace JapanTaxLaw.FracVal288699edba

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 90 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal288699edba
