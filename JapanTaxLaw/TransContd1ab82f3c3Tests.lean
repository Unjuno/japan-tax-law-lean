import JapanTaxLaw.TransContd1ab82f3c3Spec

namespace JapanTaxLaw.TransContd1ab82f3c3

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd1ab82f3c3
