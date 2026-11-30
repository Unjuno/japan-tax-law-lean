import JapanTaxLaw.TransContb47cb6518fSpec

namespace JapanTaxLaw.TransContb47cb6518f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb47cb6518f
