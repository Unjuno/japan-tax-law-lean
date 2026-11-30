import JapanTaxLaw.TransContb76e6d17a5Spec

namespace JapanTaxLaw.TransContb76e6d17a5

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb76e6d17a5
