import JapanTaxLaw.TransContd943f2efcaSpec

namespace JapanTaxLaw.TransContd943f2efca

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd943f2efca
