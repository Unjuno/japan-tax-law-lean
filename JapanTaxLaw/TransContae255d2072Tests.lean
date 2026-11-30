import JapanTaxLaw.TransContae255d2072Spec

namespace JapanTaxLaw.TransContae255d2072

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContae255d2072
