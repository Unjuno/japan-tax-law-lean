import JapanTaxLaw.TransContf8432e9839Spec

namespace JapanTaxLaw.TransContf8432e9839

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf8432e9839
