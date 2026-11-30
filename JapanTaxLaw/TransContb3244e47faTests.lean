import JapanTaxLaw.TransContb3244e47faSpec

namespace JapanTaxLaw.TransContb3244e47fa

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb3244e47fa
