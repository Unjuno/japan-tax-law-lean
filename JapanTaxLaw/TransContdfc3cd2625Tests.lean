import JapanTaxLaw.TransContdfc3cd2625Spec

namespace JapanTaxLaw.TransContdfc3cd2625

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContdfc3cd2625
