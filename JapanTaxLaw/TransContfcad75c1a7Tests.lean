import JapanTaxLaw.TransContfcad75c1a7Spec

namespace JapanTaxLaw.TransContfcad75c1a7

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContfcad75c1a7
