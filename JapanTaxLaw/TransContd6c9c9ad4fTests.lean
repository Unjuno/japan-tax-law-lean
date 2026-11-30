import JapanTaxLaw.TransContd6c9c9ad4fSpec

namespace JapanTaxLaw.TransContd6c9c9ad4f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd6c9c9ad4f
