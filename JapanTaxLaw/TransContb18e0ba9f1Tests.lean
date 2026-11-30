import JapanTaxLaw.TransContb18e0ba9f1Spec

namespace JapanTaxLaw.TransContb18e0ba9f1

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb18e0ba9f1
