import JapanTaxLaw.TransContf5ccca7c35Spec

namespace JapanTaxLaw.TransContf5ccca7c35

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf5ccca7c35
