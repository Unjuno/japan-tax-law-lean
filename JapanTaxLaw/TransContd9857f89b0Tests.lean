import JapanTaxLaw.TransContd9857f89b0Spec

namespace JapanTaxLaw.TransContd9857f89b0

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd9857f89b0
