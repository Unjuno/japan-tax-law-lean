import JapanTaxLaw.TransContd199694a97Spec

namespace JapanTaxLaw.TransContd199694a97

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd199694a97
