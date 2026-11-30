import JapanTaxLaw.TransContbeea772ee4Spec

namespace JapanTaxLaw.TransContbeea772ee4

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContbeea772ee4
