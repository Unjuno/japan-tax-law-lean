import JapanTaxLaw.TransContd1ddf4917dSpec

namespace JapanTaxLaw.TransContd1ddf4917d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd1ddf4917d
