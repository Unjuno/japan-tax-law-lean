import JapanTaxLaw.TransContf48acd581dSpec

namespace JapanTaxLaw.TransContf48acd581d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf48acd581d
