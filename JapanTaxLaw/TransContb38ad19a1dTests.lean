import JapanTaxLaw.TransContb38ad19a1dSpec

namespace JapanTaxLaw.TransContb38ad19a1d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb38ad19a1d
