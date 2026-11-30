import JapanTaxLaw.TransContaeb607fc13Spec

namespace JapanTaxLaw.TransContaeb607fc13

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContaeb607fc13
