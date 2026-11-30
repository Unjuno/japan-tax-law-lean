import JapanTaxLaw.TransContebb406f86cSpec

namespace JapanTaxLaw.TransContebb406f86c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContebb406f86c
