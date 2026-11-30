import JapanTaxLaw.TransContc25d2cf148Spec

namespace JapanTaxLaw.TransContc25d2cf148

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc25d2cf148
