import JapanTaxLaw.TransContcf0b59a649Spec

namespace JapanTaxLaw.TransContcf0b59a649

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContcf0b59a649
