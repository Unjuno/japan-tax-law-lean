import JapanTaxLaw.TransContbd1467c0baSpec

namespace JapanTaxLaw.TransContbd1467c0ba

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContbd1467c0ba
