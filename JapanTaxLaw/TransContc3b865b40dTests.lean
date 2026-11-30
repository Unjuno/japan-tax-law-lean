import JapanTaxLaw.TransContc3b865b40dSpec

namespace JapanTaxLaw.TransContc3b865b40d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc3b865b40d
