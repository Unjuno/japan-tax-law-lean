import JapanTaxLaw.TransContcba50c8e17Spec

namespace JapanTaxLaw.TransContcba50c8e17

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContcba50c8e17
