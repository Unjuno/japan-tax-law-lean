import JapanTaxLaw.TransContb7e4918e83Spec

namespace JapanTaxLaw.TransContb7e4918e83

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb7e4918e83
