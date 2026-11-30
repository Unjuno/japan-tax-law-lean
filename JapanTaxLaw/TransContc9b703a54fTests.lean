import JapanTaxLaw.TransContc9b703a54fSpec

namespace JapanTaxLaw.TransContc9b703a54f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc9b703a54f
