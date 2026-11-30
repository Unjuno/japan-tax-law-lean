import JapanTaxLaw.TransContfcb90dfe68Spec

namespace JapanTaxLaw.TransContfcb90dfe68

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContfcb90dfe68
