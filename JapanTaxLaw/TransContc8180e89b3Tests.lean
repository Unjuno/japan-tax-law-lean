import JapanTaxLaw.TransContc8180e89b3Spec

namespace JapanTaxLaw.TransContc8180e89b3

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc8180e89b3
