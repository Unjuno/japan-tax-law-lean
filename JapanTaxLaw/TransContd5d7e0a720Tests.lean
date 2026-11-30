import JapanTaxLaw.TransContd5d7e0a720Spec

namespace JapanTaxLaw.TransContd5d7e0a720

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd5d7e0a720
