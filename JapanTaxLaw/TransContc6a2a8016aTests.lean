import JapanTaxLaw.TransContc6a2a8016aSpec

namespace JapanTaxLaw.TransContc6a2a8016a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc6a2a8016a
