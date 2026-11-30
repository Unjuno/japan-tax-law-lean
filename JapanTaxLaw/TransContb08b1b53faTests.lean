import JapanTaxLaw.TransContb08b1b53faSpec

namespace JapanTaxLaw.TransContb08b1b53fa

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb08b1b53fa
