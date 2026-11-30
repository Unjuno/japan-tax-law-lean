import JapanTaxLaw.TransContc720c365abSpec

namespace JapanTaxLaw.TransContc720c365ab

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc720c365ab
