import JapanTaxLaw.TransContc7d1deab5cSpec

namespace JapanTaxLaw.TransContc7d1deab5c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc7d1deab5c
