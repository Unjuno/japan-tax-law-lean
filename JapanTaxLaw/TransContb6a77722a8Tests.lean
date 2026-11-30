import JapanTaxLaw.TransContb6a77722a8Spec

namespace JapanTaxLaw.TransContb6a77722a8

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb6a77722a8
