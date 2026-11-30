import JapanTaxLaw.TransContd0b1e60a8dSpec

namespace JapanTaxLaw.TransContd0b1e60a8d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd0b1e60a8d
