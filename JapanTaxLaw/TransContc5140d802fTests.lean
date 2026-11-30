import JapanTaxLaw.TransContc5140d802fSpec

namespace JapanTaxLaw.TransContc5140d802f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc5140d802f
