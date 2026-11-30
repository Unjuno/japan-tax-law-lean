import JapanTaxLaw.TransContae1b5c8c4eSpec

namespace JapanTaxLaw.TransContae1b5c8c4e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContae1b5c8c4e
