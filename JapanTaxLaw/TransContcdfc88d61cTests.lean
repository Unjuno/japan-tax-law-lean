import JapanTaxLaw.TransContcdfc88d61cSpec

namespace JapanTaxLaw.TransContcdfc88d61c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContcdfc88d61c
