import JapanTaxLaw.TransContef89b67de8Spec

namespace JapanTaxLaw.TransContef89b67de8

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContef89b67de8
