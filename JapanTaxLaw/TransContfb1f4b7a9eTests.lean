import JapanTaxLaw.TransContfb1f4b7a9eSpec

namespace JapanTaxLaw.TransContfb1f4b7a9e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContfb1f4b7a9e
