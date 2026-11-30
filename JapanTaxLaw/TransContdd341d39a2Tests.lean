import JapanTaxLaw.TransContdd341d39a2Spec

namespace JapanTaxLaw.TransContdd341d39a2

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContdd341d39a2
