import JapanTaxLaw.TransContd8f01437b6Spec

namespace JapanTaxLaw.TransContd8f01437b6

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd8f01437b6
