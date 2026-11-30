import JapanTaxLaw.TransContc62999d209Spec

namespace JapanTaxLaw.TransContc62999d209

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc62999d209
