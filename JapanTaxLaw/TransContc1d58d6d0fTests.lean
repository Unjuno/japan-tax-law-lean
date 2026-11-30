import JapanTaxLaw.TransContc1d58d6d0fSpec

namespace JapanTaxLaw.TransContc1d58d6d0f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc1d58d6d0f
