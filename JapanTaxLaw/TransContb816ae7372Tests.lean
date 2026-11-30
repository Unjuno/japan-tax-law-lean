import JapanTaxLaw.TransContb816ae7372Spec

namespace JapanTaxLaw.TransContb816ae7372

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb816ae7372
