import JapanTaxLaw.TransContd8fb110b5dSpec

namespace JapanTaxLaw.TransContd8fb110b5d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd8fb110b5d
