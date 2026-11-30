import JapanTaxLaw.TransContb0a83b9dc6Spec

namespace JapanTaxLaw.TransContb0a83b9dc6

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb0a83b9dc6
