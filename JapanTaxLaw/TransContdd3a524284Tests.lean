import JapanTaxLaw.TransContdd3a524284Spec

namespace JapanTaxLaw.TransContdd3a524284

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContdd3a524284
