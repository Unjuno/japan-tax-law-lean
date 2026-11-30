import JapanTaxLaw.TransContaf97b6f67eSpec

namespace JapanTaxLaw.TransContaf97b6f67e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContaf97b6f67e
