import JapanTaxLaw.TransContb72a1ba4a8Spec

namespace JapanTaxLaw.TransContb72a1ba4a8

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb72a1ba4a8
