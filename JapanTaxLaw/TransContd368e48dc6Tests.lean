import JapanTaxLaw.TransContd368e48dc6Spec

namespace JapanTaxLaw.TransContd368e48dc6

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd368e48dc6
