import JapanTaxLaw.TransContd4d237b57fSpec

namespace JapanTaxLaw.TransContd4d237b57f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd4d237b57f
