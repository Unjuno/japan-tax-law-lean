import JapanTaxLaw.TransContc680cd072bSpec

namespace JapanTaxLaw.TransContc680cd072b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc680cd072b
