import JapanTaxLaw.TransContbedf10bad5Spec

namespace JapanTaxLaw.TransContbedf10bad5

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContbedf10bad5
