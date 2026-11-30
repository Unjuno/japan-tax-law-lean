import JapanTaxLaw.TransContc08c36caf7Spec

namespace JapanTaxLaw.TransContc08c36caf7

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc08c36caf7
