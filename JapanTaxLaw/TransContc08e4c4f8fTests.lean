import JapanTaxLaw.TransContc08e4c4f8fSpec

namespace JapanTaxLaw.TransContc08e4c4f8f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc08e4c4f8f
