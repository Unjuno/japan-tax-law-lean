import JapanTaxLaw.TransContab2788b178Spec

namespace JapanTaxLaw.TransContab2788b178

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContab2788b178
