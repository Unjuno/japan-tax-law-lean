import JapanTaxLaw.TransContc524997625Spec

namespace JapanTaxLaw.TransContc524997625

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc524997625
