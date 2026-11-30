import JapanTaxLaw.TransContb5b75db93cSpec

namespace JapanTaxLaw.TransContb5b75db93c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb5b75db93c
