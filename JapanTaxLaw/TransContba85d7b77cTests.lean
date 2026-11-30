import JapanTaxLaw.TransContba85d7b77cSpec

namespace JapanTaxLaw.TransContba85d7b77c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContba85d7b77c
