import JapanTaxLaw.TransContaf17aed278Spec

namespace JapanTaxLaw.TransContaf17aed278

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContaf17aed278
