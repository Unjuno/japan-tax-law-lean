import JapanTaxLaw.TransContb573533f15Spec

namespace JapanTaxLaw.TransContb573533f15

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb573533f15
