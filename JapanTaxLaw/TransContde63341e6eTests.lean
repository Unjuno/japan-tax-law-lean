import JapanTaxLaw.TransContde63341e6eSpec

namespace JapanTaxLaw.TransContde63341e6e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContde63341e6e
