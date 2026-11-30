import JapanTaxLaw.TransContc7536426baSpec

namespace JapanTaxLaw.TransContc7536426ba

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc7536426ba
