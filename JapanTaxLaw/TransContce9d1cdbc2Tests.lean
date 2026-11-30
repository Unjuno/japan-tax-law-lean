import JapanTaxLaw.TransContce9d1cdbc2Spec

namespace JapanTaxLaw.TransContce9d1cdbc2

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContce9d1cdbc2
