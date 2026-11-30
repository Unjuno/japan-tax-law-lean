import JapanTaxLaw.TransContab47b534a5Spec

namespace JapanTaxLaw.TransContab47b534a5

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContab47b534a5
