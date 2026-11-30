import JapanTaxLaw.TransContf5feea56faSpec

namespace JapanTaxLaw.TransContf5feea56fa

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf5feea56fa
