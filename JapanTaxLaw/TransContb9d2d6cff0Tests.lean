import JapanTaxLaw.TransContb9d2d6cff0Spec

namespace JapanTaxLaw.TransContb9d2d6cff0

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb9d2d6cff0
