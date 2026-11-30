import JapanTaxLaw.TransContc2101df63bSpec

namespace JapanTaxLaw.TransContc2101df63b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc2101df63b
