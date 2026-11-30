import JapanTaxLaw.TransContb6105273edSpec

namespace JapanTaxLaw.TransContb6105273ed

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb6105273ed
