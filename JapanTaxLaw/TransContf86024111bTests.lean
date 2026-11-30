import JapanTaxLaw.TransContf86024111bSpec

namespace JapanTaxLaw.TransContf86024111b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf86024111b
