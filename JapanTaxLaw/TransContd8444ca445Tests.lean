import JapanTaxLaw.TransContd8444ca445Spec

namespace JapanTaxLaw.TransContd8444ca445

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd8444ca445
