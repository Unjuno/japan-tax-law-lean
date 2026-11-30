import JapanTaxLaw.TransContd758617a0dSpec

namespace JapanTaxLaw.TransContd758617a0d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd758617a0d
