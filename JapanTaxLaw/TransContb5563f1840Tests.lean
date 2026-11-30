import JapanTaxLaw.TransContb5563f1840Spec

namespace JapanTaxLaw.TransContb5563f1840

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb5563f1840
