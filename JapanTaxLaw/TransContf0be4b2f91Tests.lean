import JapanTaxLaw.TransContf0be4b2f91Spec

namespace JapanTaxLaw.TransContf0be4b2f91

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf0be4b2f91
