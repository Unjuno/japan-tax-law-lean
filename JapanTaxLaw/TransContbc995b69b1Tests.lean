import JapanTaxLaw.TransContbc995b69b1Spec

namespace JapanTaxLaw.TransContbc995b69b1

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContbc995b69b1
