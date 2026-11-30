import JapanTaxLaw.TransContbeef0a1ee8Spec

namespace JapanTaxLaw.TransContbeef0a1ee8

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContbeef0a1ee8
