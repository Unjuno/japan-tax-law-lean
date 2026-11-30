import JapanTaxLaw.TransContaa81aa2a6fSpec

namespace JapanTaxLaw.TransContaa81aa2a6f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContaa81aa2a6f
