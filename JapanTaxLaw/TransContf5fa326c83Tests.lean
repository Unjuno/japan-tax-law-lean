import JapanTaxLaw.TransContf5fa326c83Spec

namespace JapanTaxLaw.TransContf5fa326c83

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf5fa326c83
