import JapanTaxLaw.TransContc22c005b6bSpec

namespace JapanTaxLaw.TransContc22c005b6b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc22c005b6b
