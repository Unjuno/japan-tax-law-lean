import JapanTaxLaw.TransContc94e91fb6aSpec

namespace JapanTaxLaw.TransContc94e91fb6a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc94e91fb6a
