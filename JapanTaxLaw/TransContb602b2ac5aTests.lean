import JapanTaxLaw.TransContb602b2ac5aSpec

namespace JapanTaxLaw.TransContb602b2ac5a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb602b2ac5a
