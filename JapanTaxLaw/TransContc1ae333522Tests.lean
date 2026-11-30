import JapanTaxLaw.TransContc1ae333522Spec

namespace JapanTaxLaw.TransContc1ae333522

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc1ae333522
