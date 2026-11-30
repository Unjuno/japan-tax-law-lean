import JapanTaxLaw.TransContb461d4de6eSpec

namespace JapanTaxLaw.TransContb461d4de6e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb461d4de6e
