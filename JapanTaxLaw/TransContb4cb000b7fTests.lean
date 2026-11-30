import JapanTaxLaw.TransContb4cb000b7fSpec

namespace JapanTaxLaw.TransContb4cb000b7f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb4cb000b7f
