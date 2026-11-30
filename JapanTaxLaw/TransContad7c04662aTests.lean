import JapanTaxLaw.TransContad7c04662aSpec

namespace JapanTaxLaw.TransContad7c04662a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContad7c04662a
