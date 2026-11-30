import JapanTaxLaw.TransContc8f82e3734Spec

namespace JapanTaxLaw.TransContc8f82e3734

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc8f82e3734
