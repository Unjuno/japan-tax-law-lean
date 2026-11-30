import JapanTaxLaw.TransContb98b79a151Spec

namespace JapanTaxLaw.TransContb98b79a151

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb98b79a151
