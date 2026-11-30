import JapanTaxLaw.TransContf6677e6ef4Spec

namespace JapanTaxLaw.TransContf6677e6ef4

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf6677e6ef4
