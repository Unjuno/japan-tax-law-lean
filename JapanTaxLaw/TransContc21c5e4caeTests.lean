import JapanTaxLaw.TransContc21c5e4caeSpec

namespace JapanTaxLaw.TransContc21c5e4cae

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc21c5e4cae
