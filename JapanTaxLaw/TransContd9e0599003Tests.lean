import JapanTaxLaw.TransContd9e0599003Spec

namespace JapanTaxLaw.TransContd9e0599003

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd9e0599003
