import JapanTaxLaw.TransContd59e9df7fbSpec

namespace JapanTaxLaw.TransContd59e9df7fb

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd59e9df7fb
