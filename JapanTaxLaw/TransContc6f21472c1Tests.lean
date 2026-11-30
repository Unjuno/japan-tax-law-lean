import JapanTaxLaw.TransContc6f21472c1Spec

namespace JapanTaxLaw.TransContc6f21472c1

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc6f21472c1
