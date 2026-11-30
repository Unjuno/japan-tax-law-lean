import JapanTaxLaw.TransContc0b0c9a77cSpec

namespace JapanTaxLaw.TransContc0b0c9a77c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc0b0c9a77c
