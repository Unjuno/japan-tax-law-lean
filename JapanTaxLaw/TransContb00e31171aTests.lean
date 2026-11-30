import JapanTaxLaw.TransContb00e31171aSpec

namespace JapanTaxLaw.TransContb00e31171a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb00e31171a
