import JapanTaxLaw.TransContc21f96b964Spec

namespace JapanTaxLaw.TransContc21f96b964

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc21f96b964
