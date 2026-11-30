import JapanTaxLaw.TransContcc968f4b00Spec

namespace JapanTaxLaw.TransContcc968f4b00

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContcc968f4b00
