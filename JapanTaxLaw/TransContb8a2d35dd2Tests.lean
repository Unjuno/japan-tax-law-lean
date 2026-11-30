import JapanTaxLaw.TransContb8a2d35dd2Spec

namespace JapanTaxLaw.TransContb8a2d35dd2

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb8a2d35dd2
