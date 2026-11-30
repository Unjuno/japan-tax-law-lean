import JapanTaxLaw.TransContd3201b67f2Spec

namespace JapanTaxLaw.TransContd3201b67f2

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd3201b67f2
