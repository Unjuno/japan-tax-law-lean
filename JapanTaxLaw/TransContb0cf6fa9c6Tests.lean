import JapanTaxLaw.TransContb0cf6fa9c6Spec

namespace JapanTaxLaw.TransContb0cf6fa9c6

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb0cf6fa9c6
