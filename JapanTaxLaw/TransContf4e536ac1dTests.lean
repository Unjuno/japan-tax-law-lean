import JapanTaxLaw.TransContf4e536ac1dSpec

namespace JapanTaxLaw.TransContf4e536ac1d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf4e536ac1d
