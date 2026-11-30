import JapanTaxLaw.TransContc3e7364525Spec

namespace JapanTaxLaw.TransContc3e7364525

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc3e7364525
