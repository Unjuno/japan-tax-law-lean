import JapanTaxLaw.TransContc2f169fdc0Spec

namespace JapanTaxLaw.TransContc2f169fdc0

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc2f169fdc0
