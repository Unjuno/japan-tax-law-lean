import JapanTaxLaw.TransContc4c021f338Spec

namespace JapanTaxLaw.TransContc4c021f338

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc4c021f338
