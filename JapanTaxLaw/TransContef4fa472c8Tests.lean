import JapanTaxLaw.TransContef4fa472c8Spec

namespace JapanTaxLaw.TransContef4fa472c8

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContef4fa472c8
