import JapanTaxLaw.TransContb2ec23416aSpec

namespace JapanTaxLaw.TransContb2ec23416a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb2ec23416a
