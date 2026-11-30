import JapanTaxLaw.TransContadf1b7c331Spec

namespace JapanTaxLaw.TransContadf1b7c331

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContadf1b7c331
