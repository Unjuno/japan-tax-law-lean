import JapanTaxLaw.TransContd5b6490276Spec

namespace JapanTaxLaw.TransContd5b6490276

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd5b6490276
