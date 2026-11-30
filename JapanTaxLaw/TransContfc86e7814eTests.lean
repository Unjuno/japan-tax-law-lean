import JapanTaxLaw.TransContfc86e7814eSpec

namespace JapanTaxLaw.TransContfc86e7814e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContfc86e7814e
