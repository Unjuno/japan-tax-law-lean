import JapanTaxLaw.TransContf12c230cfeSpec

namespace JapanTaxLaw.TransContf12c230cfe

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf12c230cfe
