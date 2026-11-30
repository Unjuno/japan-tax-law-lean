import JapanTaxLaw.TransContfcce3674abSpec

namespace JapanTaxLaw.TransContfcce3674ab

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContfcce3674ab
