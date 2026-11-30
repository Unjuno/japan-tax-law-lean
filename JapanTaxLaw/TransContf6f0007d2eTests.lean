import JapanTaxLaw.TransContf6f0007d2eSpec

namespace JapanTaxLaw.TransContf6f0007d2e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf6f0007d2e
