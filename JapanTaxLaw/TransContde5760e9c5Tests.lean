import JapanTaxLaw.TransContde5760e9c5Spec

namespace JapanTaxLaw.TransContde5760e9c5

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContde5760e9c5
