import JapanTaxLaw.TransContc7e0ab2ce0Spec

namespace JapanTaxLaw.TransContc7e0ab2ce0

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc7e0ab2ce0
