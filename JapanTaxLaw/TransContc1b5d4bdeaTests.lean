import JapanTaxLaw.TransContc1b5d4bdeaSpec

namespace JapanTaxLaw.TransContc1b5d4bdea

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc1b5d4bdea
