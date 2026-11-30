import JapanTaxLaw.TransContb73eba6fb4Spec

namespace JapanTaxLaw.TransContb73eba6fb4

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb73eba6fb4
