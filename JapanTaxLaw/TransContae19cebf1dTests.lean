import JapanTaxLaw.TransContae19cebf1dSpec

namespace JapanTaxLaw.TransContae19cebf1d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContae19cebf1d
