import JapanTaxLaw.TransContf8d17728abSpec

namespace JapanTaxLaw.TransContf8d17728ab

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf8d17728ab
