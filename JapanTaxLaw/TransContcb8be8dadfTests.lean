import JapanTaxLaw.TransContcb8be8dadfSpec

namespace JapanTaxLaw.TransContcb8be8dadf

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContcb8be8dadf
