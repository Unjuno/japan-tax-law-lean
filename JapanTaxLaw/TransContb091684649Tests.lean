import JapanTaxLaw.TransContb091684649Spec

namespace JapanTaxLaw.TransContb091684649

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb091684649
