import JapanTaxLaw.TransContaa014e498fSpec

namespace JapanTaxLaw.TransContaa014e498f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContaa014e498f
