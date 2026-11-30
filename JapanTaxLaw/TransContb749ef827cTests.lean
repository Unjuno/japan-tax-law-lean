import JapanTaxLaw.TransContb749ef827cSpec

namespace JapanTaxLaw.TransContb749ef827c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb749ef827c
