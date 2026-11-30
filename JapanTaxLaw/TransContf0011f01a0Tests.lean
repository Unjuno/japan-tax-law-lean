import JapanTaxLaw.TransContf0011f01a0Spec

namespace JapanTaxLaw.TransContf0011f01a0

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf0011f01a0
