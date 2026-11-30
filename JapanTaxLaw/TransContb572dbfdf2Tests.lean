import JapanTaxLaw.TransContb572dbfdf2Spec

namespace JapanTaxLaw.TransContb572dbfdf2

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb572dbfdf2
