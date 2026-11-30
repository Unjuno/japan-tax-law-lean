import JapanTaxLaw.TransContae3f927badSpec

namespace JapanTaxLaw.TransContae3f927bad

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContae3f927bad
