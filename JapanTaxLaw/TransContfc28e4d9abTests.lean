import JapanTaxLaw.TransContfc28e4d9abSpec

namespace JapanTaxLaw.TransContfc28e4d9ab

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContfc28e4d9ab
