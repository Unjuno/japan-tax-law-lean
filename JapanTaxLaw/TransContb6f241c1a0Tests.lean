import JapanTaxLaw.TransContb6f241c1a0Spec

namespace JapanTaxLaw.TransContb6f241c1a0

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb6f241c1a0
