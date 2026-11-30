import JapanTaxLaw.TransContad1d12a80dSpec

namespace JapanTaxLaw.TransContad1d12a80d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContad1d12a80d
