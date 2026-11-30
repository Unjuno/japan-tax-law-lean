import JapanTaxLaw.TransContbbf1253c65Spec

namespace JapanTaxLaw.TransContbbf1253c65

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContbbf1253c65
