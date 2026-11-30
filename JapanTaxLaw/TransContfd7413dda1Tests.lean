import JapanTaxLaw.TransContfd7413dda1Spec

namespace JapanTaxLaw.TransContfd7413dda1

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContfd7413dda1
