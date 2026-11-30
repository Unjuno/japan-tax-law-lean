import JapanTaxLaw.TransContc1377e41abSpec

namespace JapanTaxLaw.TransContc1377e41ab

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc1377e41ab
