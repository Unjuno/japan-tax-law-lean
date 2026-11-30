import JapanTaxLaw.TransConteeeb858813Spec

namespace JapanTaxLaw.TransConteeeb858813

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConteeeb858813
