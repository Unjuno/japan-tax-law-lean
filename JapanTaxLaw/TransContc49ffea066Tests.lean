import JapanTaxLaw.TransContc49ffea066Spec

namespace JapanTaxLaw.TransContc49ffea066

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc49ffea066
