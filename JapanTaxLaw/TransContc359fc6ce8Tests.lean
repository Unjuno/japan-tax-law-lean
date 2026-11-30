import JapanTaxLaw.TransContc359fc6ce8Spec

namespace JapanTaxLaw.TransContc359fc6ce8

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc359fc6ce8
