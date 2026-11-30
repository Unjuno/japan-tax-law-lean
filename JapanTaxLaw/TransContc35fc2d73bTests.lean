import JapanTaxLaw.TransContc35fc2d73bSpec

namespace JapanTaxLaw.TransContc35fc2d73b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc35fc2d73b
