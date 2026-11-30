import JapanTaxLaw.TransContd979934d77Spec

namespace JapanTaxLaw.TransContd979934d77

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd979934d77
