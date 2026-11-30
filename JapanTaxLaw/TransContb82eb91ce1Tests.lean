import JapanTaxLaw.TransContb82eb91ce1Spec

namespace JapanTaxLaw.TransContb82eb91ce1

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb82eb91ce1
