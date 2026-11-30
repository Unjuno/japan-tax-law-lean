import JapanTaxLaw.TransContdb9a0d5b45Spec

namespace JapanTaxLaw.TransContdb9a0d5b45

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContdb9a0d5b45
